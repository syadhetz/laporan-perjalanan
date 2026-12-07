alter table public.reports drop constraint reports_status_check;
alter table public.reports add constraint reports_status_check check(status in ('draft','diajukan','disetujui','ditolak','selesai'));
alter policy report_edit on public.reports with check(owner=auth.uid() and status in ('draft','diajukan','selesai'));
