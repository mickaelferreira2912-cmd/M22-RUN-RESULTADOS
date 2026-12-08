# Corrida M22 RUN · Resultados oficiais

Site estático compatível com GitHub Pages. Os resultados são carregados de `resultados.json`; não há backend, login ou banco de dados.

## Publicar no GitHub Pages

1. Envie `index.html`, `style.css`, `app.js` e `resultados.json` para um repositório.
2. Em **Settings → Pages**, selecione a branch e a pasta raiz (`/root`).
3. Abra a URL gerada pelo GitHub Pages.

Para testar localmente, sirva a pasta com qualquer servidor estático (por exemplo, `python -m http.server 8000`) e acesse `http://localhost:8000`.

O site está preparado para Supabase. Execute `supabase-schema.sql` no SQL Editor do projeto, crie um usuário administrativo em Authentication → Users e use a área da organização para importar o JSON. O site lê a tabela `resultados` online e mantém `resultados.json` como fallback.
