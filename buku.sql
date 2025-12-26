-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Waktu pembuatan: 26 Des 2025 pada 19.17
-- Versi server: 8.4.3
-- Versi PHP: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `perpustakaan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `buku`
--

CREATE TABLE `buku` (
  `id` int NOT NULL,
  `judul` varchar(255) NOT NULL,
  `penulis` varchar(100) NOT NULL,
  `tahun_terbit` int DEFAULT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `isbn` varchar(20) DEFAULT NULL,
  `stok` int DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data untuk tabel `buku`
--

INSERT INTO `buku` (`id`, `judul`, `penulis`, `tahun_terbit`, `kategori`, `isbn`, `stok`, `created_at`, `updated_at`) VALUES
(1, 'Pemrograman Java', 'Budi Raharjo', 2020, 'Teknologi', '978-623-001234-5', 10, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(2, 'Struktur Data', 'Rinaldi Munir', 2019, 'Teknologi', '978-602-851993-9', 8, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(3, 'Database System', 'Elmasri Navathe', 2016, 'Teknologi', '978-013-214498-8', 5, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(4, 'Algoritma Pemrograman', 'Indriani', 2021, 'Teknologi', '978-602-623456-7', 12, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(5, 'Bumi Manusia', 'Pramoedya Ananta Toer', 1980, 'Sastra', '978-979-865925-0', 15, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(6, 'Laskar Pelangi', 'Andrea Hirata', 2005, 'Sastra', '978-979-306279-6', 20, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(7, 'Negeri 5 Menara', 'Ahmad Fuadi', 2009, 'Sastra', '978-979-122720-3', 14, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(8, 'Clean Code', 'Robert C. Martin', 2008, 'Teknologi', '978-013-235088-4', 7, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(9, 'Artificial Intelligence', 'Stuart Russell', 2021, 'Teknologi', '978-013-461099-3', 6, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(10, 'Pemrograman Web', 'Rosa A.S', 2018, 'Teknologi', '978-602-623458-1', 9, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(11, 'Sistem Operasi', 'Abraham Silberschatz', 2019, 'Teknologi', '978-111-945633-9', 8, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(12, 'Jaringan Komputer', 'Andrew S. Tanenbaum', 2017, 'Teknologi', '978-013-212695-3', 10, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(13, 'Pemrograman Python', 'Wes McKinney', 2020, 'Teknologi', '978-149-195766-0', 11, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(14, 'Data Mining', 'Jiawei Han', 2012, 'Teknologi', '978-012-381479-1', 6, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(15, 'Machine Learning', 'Tom Mitchell', 1997, 'Teknologi', '978-007-042807-2', 5, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(16, 'Ayat-Ayat Cinta', 'Habiburrahman El Shirazy', 2004, 'Sastra', '978-979-306279-1', 18, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(17, 'Perahu Kertas', 'Dewi Lestari', 2009, 'Sastra', '978-979-122721-0', 16, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(18, 'Filosofi Teras', 'Henry Manampiring', 2018, 'Filsafat', '978-602-412518-1', 13, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(19, 'Atomic Habits', 'James Clear', 2018, 'Pengembangan Diri', '978-073-521129-2', 20, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(20, 'The Psychology of Money', 'Morgan Housel', 2020, 'Ekonomi', '978-085-719768-9', 12, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(21, 'Rich Dad Poor Dad', 'Robert T. Kiyosaki', 1997, 'Ekonomi', '978-161-268019-4', 14, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(22, 'Think and Grow Rich', 'Napoleon Hill', 1937, 'Pengembangan Diri', '978-158-542433-7', 10, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(23, 'Sapiens', 'Yuval Noah Harari', 2011, 'Sejarah', '978-006-231609-7', 9, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(24, 'Homo Deus', 'Yuval Noah Harari', 2015, 'Sejarah', '978-006-246431-6', 8, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(25, '21 Lessons for the 21st Century', 'Yuval Noah Harari', 2018, 'Sejarah', '978-052-551217-2', 7, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(26, 'Pemrograman C++', 'Bjarne Stroustrup', 2013, 'Teknologi', '978-032-156384-2', 6, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(27, 'JavaScript The Good Parts', 'Douglas Crockford', 2008, 'Teknologi', '978-059-651774-8', 5, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(28, 'Laravel Framework', 'Taylor Otwell', 2020, 'Teknologi', '978-109-121365-1', 9, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(29, 'Node.js Design Patterns', 'Mario Casciaro', 2020, 'Teknologi', '978-183-921411-0', 6, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(30, 'RESTful API Design', 'Matthias Biehl', 2016, 'Teknologi', '978-149-190460-2', 7, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(31, 'Metodologi Penelitian', 'Sugiyono', 2017, 'Pendidikan', '978-602-289520-5', 15, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(32, 'Statistika', 'Sudjana', 2005, 'Pendidikan', '978-979-518071-9', 10, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(33, 'Manajemen Proyek', 'Harold Kerzner', 2013, 'Manajemen', '978-111-802227-6', 6, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(34, 'Kewirausahaan', 'Suryana', 2016, 'Bisnis', '978-602-289523-6', 12, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(35, 'Akuntansi Dasar', 'Warren Reeve', 2014, 'Ekonomi', '978-113-395536-5', 9, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(36, 'Pengantar Ilmu Komputer', 'Donald E. Knuth', 2011, 'Teknologi', '978-032-175104-1', 5, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(37, 'Cloud Computing', 'Rajkumar Buyya', 2013, 'Teknologi', '978-012-407675-4', 6, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(38, 'Cyber Security', 'William Stallings', 2018, 'Teknologi', '978-013-410161-3', 7, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(39, 'Big Data Analytics', 'Viktor Mayer-Schönberger', 2016, 'Teknologi', '978-054-400269-2', 8, '2025-12-26 16:12:22', '2025-12-26 16:12:22'),
(41, 'Record Of Ragnarok', 'Panca bianggi', 2005, 'Persia', '1231333', 5, '2025-12-26 17:04:41', '2025-12-26 17:05:02');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `buku`
--
ALTER TABLE `buku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `isbn` (`isbn`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `buku`
--
ALTER TABLE `buku`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
