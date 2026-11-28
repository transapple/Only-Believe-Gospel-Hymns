create table if not exists public.account_deletions (
  id bigint generated always as identity primary key,
  username text, name text, phone text, pastor text, device text,
  reason text default 'self-deleted',
  restored boolean default false,
  deleted_at timestamptz default now()
);
alter table public.account_deletions enable row level security;
create policy "app can log deletions" on public.account_deletions for insert to anon, authenticated with check (true);
create policy "app can read deletions" on public.account_deletions for select to anon, authenticated using (true);
create policy "app can mark restored" on public.account_deletions for update to anon, authenticated using (true) with check (true);
