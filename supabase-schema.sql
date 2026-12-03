-- Execute este arquivo no SQL Editor do seu projeto Supabase.
create table if not exists public.activities (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  category text not null default 'Trabalho',
  color text not null default '#8b7cf6',
  start_date date not null,
  start_time time not null,
  end_time time not null,
  repeat text not null default 'none' check (repeat in ('none','weekly')),
  created_at timestamptz not null default now(),
  constraint valid_activity_time check (end_time > start_time)
);
alter table public.activities enable row level security;
drop policy if exists "Users can read own activities" on public.activities;
create policy "Users can read own activities" on public.activities for select using (auth.uid() = user_id);
drop policy if exists "Users can insert own activities" on public.activities;
create policy "Users can insert own activities" on public.activities for insert with check (auth.uid() = user_id);
drop policy if exists "Users can update own activities" on public.activities;
create policy "Users can update own activities" on public.activities for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
drop policy if exists "Users can delete own activities" on public.activities;
create policy "Users can delete own activities" on public.activities for delete using (auth.uid() = user_id);
