-- Run once in Supabase SQL Editor. No existing reports modified.
begin;
create or replace function public.slp_database_usage()
returns jsonb language plpgsql security definer set search_path = '' as $$
begin
 if public.my_role() is distinct from 'admin' then raise exception 'Admin only' using errcode='42501'; end if;
 return jsonb_build_object('database_bytes',pg_catalog.pg_database_size(pg_catalog.current_database()),'reports_bytes',pg_catalog.pg_total_relation_size('public.reports'::regclass),'checked_at',now());
end $$;
revoke all on function public.slp_database_usage() from public, anon, authenticated;
grant execute on function public.slp_database_usage() to authenticated;
commit;
