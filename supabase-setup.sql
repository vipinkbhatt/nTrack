-- nTrack cloud backup: run once in Supabase > SQL Editor
create table if not exists public.scans (
  id bigint primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  rating text,
  updated_at timestamptz not null default now()
);

alter table public.scans enable row level security;

drop policy if exists "owner reads own scans" on public.scans;
drop policy if exists "owner inserts own scans" on public.scans;
drop policy if exists "owner updates own scans" on public.scans;
drop policy if exists "owner deletes own scans" on public.scans;

create policy "owner reads own scans" on public.scans for select to authenticated using (auth.uid() = user_id);
create policy "owner inserts own scans" on public.scans for insert to authenticated with check (auth.uid() = user_id);
create policy "owner updates own scans" on public.scans for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "owner deletes own scans" on public.scans for delete to authenticated using (auth.uid() = user_id);

revoke all on public.scans from anon;
grant select, insert, update, delete on public.scans to authenticated;
