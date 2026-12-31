# Media Pembelajaran Bola Basket
Media pembelajaran teknik dasar bola basket untuk pemula, dilengkapi materi, kuis, refleksi, dan formulir uji coba Penguji 1 dan Penguji 2.

## Menyiapkan Supabase

1. Di Supabase Dashboard, buka **SQL Editor** dan jalankan `supabase/schema.sql`.
2. Di **Authentication → Users**, buat akun untuk `nayla.assiffas@gmail.com` dan konfirmasi alamat email jika diminta. Gunakan kata sandi akun Supabase, bukan kata sandi database.
3. Pastikan **Row Level Security** aktif pada tabel `learning_submissions`. SQL di atas mengizinkan pengiriman jawaban tanpa login, tetapi hanya akun pemilik dengan email tersebut yang dapat membaca jawaban.
4. Situs memakai Supabase Project URL dan publishable key. Publishable key memang boleh ada di kode web; **jangan pernah menaruh `sb_secret_...` atau service-role key di situs, repository, atau browser**.

Setelah SQL dijalankan dan akun pemilik tersedia, peserta dapat mengirim hasil kuis, refleksi, serta evaluasi Penguji 1/2. Nayla masuk dari bagian **Admin Jawaban** untuk membaca kiriman. Data penguji disimpan di tabel privat dan tidak dibuka melalui endpoint publik.
