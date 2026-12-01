-- Run once in a new dedicated Supabase project. Replace BOTH UUIDs first.
create table public.calendar_members (user_id uuid primary key references auth.users(id));
create table public.shared_calendar (id integer primary key check(id=1), payload jsonb not null, version integer not null default 0);
insert into public.shared_calendar(id,payload) values (1,'{"mine":[],"partner":[],"overrides":{}}');
alter table public.calendar_members enable row level security;
alter table public.shared_calendar enable row level security;
revoke all on public.calendar_members from anon, authenticated;
grant select on public.calendar_members to authenticated;
create policy own_membership on public.calendar_members for select to authenticated using (user_id=auth.uid());
revoke all on public.shared_calendar from anon, authenticated;
grant select, update on public.shared_calendar to authenticated;
create policy member_read on public.shared_calendar for select to authenticated using (exists(select 1 from public.calendar_members where user_id=auth.uid()));
create policy member_update on public.shared_calendar for update to authenticated using (exists(select 1 from public.calendar_members where user_id=auth.uid())) with check (exists(select 1 from public.calendar_members where user_id=auth.uid()));
insert into public.calendar_members(user_id) values ('REPLACE_UUID_1'),('REPLACE_UUID_2');
