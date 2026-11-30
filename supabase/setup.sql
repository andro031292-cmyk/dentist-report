create table if not exists public.doctor_reports (user_id uuid primary key references auth.users(id) on delete cascade, report jsonb not null default '{}'::jsonb);
alter table public.doctor_reports enable row level security;
revoke all on public.doctor_reports from anon;
grant select, insert, update, delete on public.doctor_reports to authenticated;
create policy doctor_own_reports on public.doctor_reports for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
