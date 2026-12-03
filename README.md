# Minha Semana

Aplicativo de rotina semanal responsivo.

## Publicar no GitHub Pages
1. Abra **Settings → Pages** neste repositório.
2. Em **Build and deployment**, selecione **Deploy from a branch**.
3. Escolha a branch **main** e a pasta **/(root)**. Salve.
4. Aguarde o GitHub concluir a publicação. Endereço esperado: https://igoreditor710.github.io/minha-semana/

## Modo local
Sem Supabase configurado, as atividades são salvas no armazenamento local do navegador deste aparelho. Elas não sincronizam entre dispositivos.

## Ativar login e sincronização (Supabase)
1. Crie um projeto no Supabase.
2. No painel, abra **SQL Editor**, cole o conteúdo de `supabase-schema.sql` e execute.
3. Em **Project Settings → API**, copie a **Project URL** e a chave **anon/public**.
4. No arquivo `index.html`, substitua os dois valores no início do módulo:
   - `COLE_A_URL_DO_SUPABASE_AQUI`
   - `COLE_A_CHAVE_ANON_PUBLIC_AQUI`
5. Faça commit das alterações. Não use a chave `service_role` no navegador.

A chave anon/public é destinada ao frontend; o isolamento dos dados é feito pelas políticas RLS do SQL.
