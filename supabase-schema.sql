create table if not exists public.resultados (
  id text primary key,
  nome text not null,
  peito text not null,
  sexo text,
  categoria text not null,
  tempo text not null,
  ritmo text,
  posicao integer
);

alter table public.resultados alter column posicao drop not null;

alter table public.resultados enable row level security;

grant usage on schema public to anon, authenticated;
grant select on public.resultados to anon, authenticated;

drop policy if exists "Resultados públicos para leitura" on public.resultados;
create policy "Resultados públicos para leitura" on public.resultados for select using (true);

create or replace function public.replace_resultados(novos jsonb)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is null then raise exception 'Acesso administrativo necessário'; end if;
  delete from public.resultados where true;
  insert into public.resultados (id,nome,peito,sexo,categoria,tempo,ritmo,posicao)
  select id,nome,peito,sexo,categoria,tempo,ritmo,posicao
  from jsonb_to_recordset(novos) as x(id text,nome text,peito text,sexo text,categoria text,tempo text,ritmo text,posicao integer);
end;
$$;

revoke all on function public.replace_resultados(jsonb) from public;
grant execute on function public.replace_resultados(jsonb) to authenticated;
