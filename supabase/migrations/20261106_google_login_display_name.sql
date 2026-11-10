-- Login dengan Google: pakai nama dari akun Google sebagai nama panggilan awal.
-- Aman dijalankan ulang. Hanya mengganti isi fungsi; hak akses (grant/revoke) tidak berubah.
create or replace function public.on_user_created()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.profiles(id, display_name)
  values (new.id, left(coalesce(
    nullif(trim(new.raw_user_meta_data->>'display_name'), ''),
    nullif(trim(new.raw_user_meta_data->>'full_name'), ''),
    nullif(trim(new.raw_user_meta_data->>'name'), ''),
    'Partner'), 40))
  on conflict (id) do nothing;
  return new;
end;
$$;
