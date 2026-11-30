-- Finanzas de Isabelita · tabla y reglas de seguridad
-- Pega todo esto en Supabase → SQL Editor → New query → Run

create table if not exists public.docs (
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key        text not null,
  body       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.docs enable row level security;

drop policy if exists "solo mis datos" on public.docs;
create policy "solo mis datos" on public.docs
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
