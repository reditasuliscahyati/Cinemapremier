-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 26, 2026 at 10:12 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_bioskop`
--

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `id_booking` int(11) NOT NULL,
  `id_film` int(11) NOT NULL,
  `id_schedule` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `seats` varchar(100) DEFAULT NULL,
  `tanggal` date DEFAULT NULL,
  `waktu` time DEFAULT NULL,
  `total_harga` int(11) DEFAULT NULL,
  `metode_pembayaran` varchar(50) DEFAULT NULL,
  `order_id` varchar(100) DEFAULT NULL,
  `status` enum('Pending','Confirmed','Cancelled') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`id_booking`, `id_film`, `id_schedule`, `id_user`, `seats`, `tanggal`, `waktu`, `total_harga`, `metode_pembayaran`, `order_id`, `status`) VALUES
(2, 5, 2, 5, 'B5', '2026-07-25', '19:00:00', 20000, 'DANA', 'ORD-6A64BC85AC8BB', ''),
(3, 5, 2, 5, 'E1', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A64C3A02A23F', ''),
(4, 5, 2, 5, 'C6', '0000-00-00', '19:00:00', 40000, 'DANA', 'ORD-6A64C6E0ABA5E', ''),
(6, 5, 2, 5, 'A3,A4', '0000-00-00', '19:00:00', 60000, 'DANA', 'ORD-6A64D072F367B', ''),
(8, 8, 4, 5, 'E8', '0000-00-00', '19:00:00', 55000, 'DANA', 'ORD-6A64D679E027D', ''),
(9, 5, 2, 5, 'E8', '0000-00-00', '19:00:00', 55000, 'DANA', 'ORD-6A64D8F470543', ''),
(10, 8, 4, 5, 'B5,B6', '0000-00-00', '19:00:00', 65000, 'GoPay', 'ORD-6A64E2398804D', ''),
(11, 8, 4, 5, 'A7,A8', '0000-00-00', '19:00:00', 65000, 'DANA', 'ORD-6A64E253A9871', ''),
(12, 8, 4, 5, 'E5', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A64E3FB6DBBC', ''),
(13, 8, 4, 5, 'E3', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A6579665002B', ''),
(14, 8, 5, 5, 'A5', '0000-00-00', '10:24:00', 35000, 'DANA', 'ORD-6A657E9748240', ''),
(15, 5, 2, 5, 'E6', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A657E9FA21E6', ''),
(16, 5, 2, 5, 'E2', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A657F1210674', ''),
(17, 5, 2, 5, 'E5', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A658930668EB', ''),
(18, 5, 2, 5, 'E3,E4', '0000-00-00', '19:00:00', 75000, 'DANA', 'ORD-6A65894394910', ''),
(19, 5, 6, 5, 'E4,E5', '0000-00-00', '10:00:00', 90000, 'GoPay', 'ORD-6A658A7F917F1', ''),
(20, 8, 5, 5, 'E1', '0000-00-00', '10:24:00', 45000, 'GoPay', 'ORD-6A658EA9CDC86', ''),
(21, 8, 4, 5, 'E7', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A658F8317FAC', ''),
(22, 11, 8, 5, 'E8', '0000-00-00', '12:56:00', 45000, 'DANA', 'ORD-6A6593C69DE79', ''),
(23, 8, 5, 4, 'E3,E2', '0000-00-00', '10:24:00', 75000, 'DANA', 'ORD-6A659610B18E3', ''),
(24, 8, 4, 5, 'E4', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A6598720ADC6', ''),
(25, 11, 8, 3, 'C7,C8', '2026-07-26', '12:56:00', 30000, 'CASH (Admin)', 'ORD-6A659E4A92FA9', ''),
(26, 11, 8, 3, 'E7', '2026-07-26', '12:56:00', 15000, 'CASH (Admin)', 'ORD-6A65A1953BEB3', ''),
(27, 11, 8, 5, 'E5', '0000-00-00', '12:56:00', 45000, 'DANA', 'ORD-6A65A21D8E0A3', ''),
(28, 11, 8, 3, 'E2', '2026-07-26', '12:56:00', 15000, 'CASH (Admin)', 'ORD-6A65A3E457CD0', ''),
(29, 11, 8, 3, 'E6', '2026-07-26', '12:56:00', 15000, 'CASH (Admin)', 'ORD-6A65A9DEB0C82', ''),
(30, 11, 8, 3, 'D6', '2026-07-26', '12:56:00', 15000, 'CASH (Admin)', 'ORD-6A65A9FDCC37D', ''),
(31, 11, 8, 3, 'E3,E1', '2026-07-26', '12:56:00', 75000, 'CASH (Admin)', 'ORD-6A65AD5569E37', ''),
(32, 11, 8, 3, 'D1', '2026-07-26', '12:56:00', 35000, 'CASH (Admin)', 'ORD-6A65AD685749D', ''),
(33, 8, 5, 5, 'D5,A6,D6,C6,B6,A7,B7,C7,D7,C8,A8,D8,B8,C5,C4,B5,B4,A4,A3,C3,D4,D3,B3,B2,A2,A1,B1,C1,C2,D1,D2,E4,E5,E', '0000-00-00', '10:24:00', 1095000, 'QRIS', 'ORD-6A65AF346999C', ''),
(34, 8, 4, 5, 'E1', '0000-00-00', '19:00:00', 45000, 'DANA', 'ORD-6A65C0086D729', ''),
(35, 8, 9, 3, 'E1', '2026-07-26', '22:08:00', 45000, 'CASH (Admin)', 'ORD-6A65C082C40B8', ''),
(36, 8, 9, 3, 'E2', '2026-07-26', '22:08:00', 45000, 'CASH (Admin)', 'ORD-6A65C0E7B04B6', '');

-- --------------------------------------------------------

--
-- Table structure for table `cast_film`
--

CREATE TABLE `cast_film` (
  `id_cast` int(11) NOT NULL,
  `id_film` int(11) NOT NULL,
  `nama_aktor` varchar(100) DEFAULT NULL,
  `peran` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cast_film`
--

INSERT INTO `cast_film` (`id_cast`, `id_film`, `nama_aktor`, `peran`, `foto`) VALUES
(2, 5, 'vela', 'ella', 'content://com.android.providers.media.documents/document/image%3A1000808233'),
(3, 5, 'vela', 'ella', 'content://com.android.providers.media.documents/document/image%3A1000808233'),
(4, 8, 'shin ha ri', 'redita', 'content://com.android.providers.media.documents/document/image%3A1000413708'),
(5, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(6, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(7, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(8, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(9, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(10, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(11, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(12, 9, 'anggun', 'tania', 'content://com.android.providers.media.documents/document/image%3A1000788906'),
(13, 11, 'redita', 'silis', 'content://com.android.providers.media.documents/document/image%3A1000788799'),
(14, 11, 'redita', 'silis', 'content://com.android.providers.media.documents/document/image%3A1000788799'),
(15, 11, 'nasi', 'goreng', 'content://com.android.providers.media.documents/document/image%3A1000807476');

-- --------------------------------------------------------

--
-- Table structure for table `cinema`
--

CREATE TABLE `cinema` (
  `id_cinema` int(11) NOT NULL,
  `nama_cinema` varchar(100) NOT NULL,
  `alamat` text DEFAULT NULL,
  `kota` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cinema`
--

INSERT INTO `cinema` (`id_cinema`, `nama_cinema`, `alamat`, `kota`) VALUES
(1, 'Cinepremier XXI - Studio 1', 'Kecamatan Paiton, Probolinggo', 'Probolinggo'),
(2, 'Cinepremier XXI - Studio 2', 'Kecamatan Paiton, Probolinggo', 'Probolinggo'),
(3, 'Cinepremier XXI - Studio 3', 'Kecamatan Paiton, Probolinggo', 'Probolinggo');

-- --------------------------------------------------------

--
-- Table structure for table `film`
--

CREATE TABLE `film` (
  `id_film` int(11) NOT NULL,
  `judul` varchar(150) NOT NULL,
  `genre` varchar(100) DEFAULT NULL,
  `durasi` varchar(20) DEFAULT NULL,
  `rating` varchar(10) DEFAULT NULL,
  `sinopsis` text DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `tanggal_rilis` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `film`
--

INSERT INTO `film` (`id_film`, `judul`, `genre`, `durasi`, `rating`, `sinopsis`, `status`, `poster`, `tanggal_rilis`) VALUES
(5, 'High School Frenemy', 'Drama, Aksi, Remaja', '1j 48m', '4.6', 'Akibat masalah keuangan, dua kampus dari sekolah Siamwit yang selalu bermusuhan terpaksa digabung dalam satu atap. Penyatuan ini memicu perang antar-geng di kelas 5-2, sekaligus mempertemukan kembali Saint dan Shin-dua mantan sahabat yang kini menjadi musuh bebuyutan akibat kesalahpahaman masa lalu. Ditengah tawuran dan intrik sekolah, para guru berjuang keras untuk mendamaikan mereka sebelum semuanya hancur.', 'Now Playing', 'high_school_frenemy', '2026-03-24'),
(8, 'Bussiness Proposal', 'Romantic, Comedy, Friendship', '1j 50m', '4.8', 'menceritakan kisah seorang karyawan wanita yang menggantikan temannya dalam kencan buta, tanpa tahu bahwa pria yang ia temui adalah bosnya sendiri. Cerita populer ini hadir dalam bentuk drama Korea dan adaptasi film.', 'Now Playing', 'content://com.android.providers.media.documents/document/image%3A1000811356', '0000-00-00'),
(9, 'happy birthdayyy', 'romantic, comedy', '1j', '4.9', 'happy birthday', 'Coming Soon', 'content://com.android.providers.media.documents/document/image%3A1000801538', '0000-00-00'),
(11, 'matchalatte', 'romantic', '1j', '4.6', 'matcha', 'Now Playing', 'content://com.android.providers.media.documents/document/image%3A1000786710', '0000-00-00');

-- --------------------------------------------------------

--
-- Table structure for table `schedule`
--

CREATE TABLE `schedule` (
  `id_schedule` int(11) NOT NULL,
  `id_film` int(11) NOT NULL,
  `id_cinema` int(11) NOT NULL,
  `tanggal` date NOT NULL,
  `waktu` time NOT NULL,
  `harga` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schedule`
--

INSERT INTO `schedule` (`id_schedule`, `id_film`, `id_cinema`, `tanggal`, `waktu`, `harga`) VALUES
(2, 5, 1, '2026-07-25', '19:00:00', 15000),
(4, 8, 1, '2026-07-27', '19:00:00', 25000),
(5, 8, 1, '2026-07-26', '10:24:00', 15000),
(6, 5, 1, '2026-07-27', '10:00:00', 30000),
(7, 5, 1, '2026-07-26', '12:34:00', 15000),
(8, 11, 1, '2026-07-26', '12:56:00', 15000),
(9, 8, 1, '2026-07-26', '22:08:00', 15000);

-- --------------------------------------------------------

--
-- Table structure for table `seat_status`
--

CREATE TABLE `seat_status` (
  `id_status` int(11) NOT NULL,
  `id_schedule` int(11) NOT NULL,
  `seat_number` varchar(10) DEFAULT NULL,
  `status` enum('Available','Booked') DEFAULT 'Available',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seat_status`
--

INSERT INTO `seat_status` (`id_status`, `id_schedule`, `seat_number`, `status`, `timestamp`) VALUES
(1, 2, 'A5', 'Booked', '2026-07-25 12:53:05'),
(2, 2, 'A6', 'Booked', '2026-07-25 12:53:05'),
(3, 2, 'B5', 'Booked', '2026-07-25 13:39:17'),
(4, 2, 'E1', 'Booked', '2026-07-25 14:09:36'),
(5, 2, 'C6', 'Booked', '2026-07-25 14:23:28'),
(7, 2, 'A3', 'Booked', '2026-07-25 15:04:19'),
(8, 2, 'A4', 'Booked', '2026-07-25 15:04:19'),
(10, 4, 'E8', 'Booked', '2026-07-25 15:30:01'),
(11, 2, 'E8', 'Booked', '2026-07-25 15:40:36'),
(12, 4, 'B5', 'Booked', '2026-07-25 16:20:09'),
(13, 4, 'B6', 'Booked', '2026-07-25 16:20:09'),
(14, 4, 'A7', 'Booked', '2026-07-25 16:20:35'),
(15, 4, 'A8', 'Booked', '2026-07-25 16:20:35'),
(16, 4, 'E5', 'Booked', '2026-07-25 16:27:39'),
(17, 4, 'E3', 'Booked', '2026-07-26 03:05:10'),
(18, 5, 'A5', 'Booked', '2026-07-26 03:27:19'),
(19, 2, 'E6', 'Booked', '2026-07-26 03:27:27'),
(20, 2, 'E2', 'Booked', '2026-07-26 03:29:22'),
(21, 2, 'E5', 'Booked', '2026-07-26 04:12:32'),
(22, 2, 'E3', 'Booked', '2026-07-26 04:12:51'),
(23, 2, 'E4', 'Booked', '2026-07-26 04:12:51'),
(24, 6, 'E4', 'Booked', '2026-07-26 04:18:07'),
(25, 6, 'E5', 'Booked', '2026-07-26 04:18:07'),
(26, 5, 'E1', 'Booked', '2026-07-26 04:35:53'),
(27, 4, 'E7', 'Booked', '2026-07-26 04:39:31'),
(28, 8, 'E8', 'Booked', '2026-07-26 04:57:42'),
(29, 5, 'E3', 'Booked', '2026-07-26 05:07:28'),
(30, 5, 'E2', 'Booked', '2026-07-26 05:07:28'),
(31, 4, 'E4', 'Booked', '2026-07-26 05:17:38'),
(32, 8, 'C7', 'Booked', '2026-07-26 05:42:34'),
(33, 8, 'C8', 'Booked', '2026-07-26 05:42:34'),
(34, 8, 'E7', 'Booked', '2026-07-26 05:56:37'),
(35, 8, 'E5', 'Booked', '2026-07-26 05:58:53'),
(36, 8, 'E2', 'Booked', '2026-07-26 06:06:28'),
(37, 8, 'E6', 'Booked', '2026-07-26 06:31:58'),
(38, 8, 'D6', 'Booked', '2026-07-26 06:32:29'),
(39, 8, 'E3', 'Booked', '2026-07-26 06:46:45'),
(40, 8, 'E1', 'Booked', '2026-07-26 06:46:45'),
(41, 8, 'D1', 'Booked', '2026-07-26 06:47:04'),
(42, 5, 'D5', 'Booked', '2026-07-26 06:54:44'),
(43, 5, 'A6', 'Booked', '2026-07-26 06:54:44'),
(44, 5, 'D6', 'Booked', '2026-07-26 06:54:44'),
(45, 5, 'C6', 'Booked', '2026-07-26 06:54:44'),
(46, 5, 'B6', 'Booked', '2026-07-26 06:54:44'),
(47, 5, 'A7', 'Booked', '2026-07-26 06:54:44'),
(48, 5, 'B7', 'Booked', '2026-07-26 06:54:44'),
(49, 5, 'C7', 'Booked', '2026-07-26 06:54:44'),
(50, 5, 'D7', 'Booked', '2026-07-26 06:54:44'),
(51, 5, 'C8', 'Booked', '2026-07-26 06:54:44'),
(52, 5, 'A8', 'Booked', '2026-07-26 06:54:44'),
(53, 5, 'D8', 'Booked', '2026-07-26 06:54:44'),
(54, 5, 'B8', 'Booked', '2026-07-26 06:54:44'),
(55, 5, 'C5', 'Booked', '2026-07-26 06:54:44'),
(56, 5, 'C4', 'Booked', '2026-07-26 06:54:44'),
(57, 5, 'B5', 'Booked', '2026-07-26 06:54:44'),
(58, 5, 'B4', 'Booked', '2026-07-26 06:54:44'),
(59, 5, 'A4', 'Booked', '2026-07-26 06:54:44'),
(60, 5, 'A3', 'Booked', '2026-07-26 06:54:44'),
(61, 5, 'C3', 'Booked', '2026-07-26 06:54:44'),
(62, 5, 'D4', 'Booked', '2026-07-26 06:54:44'),
(63, 5, 'D3', 'Booked', '2026-07-26 06:54:44'),
(64, 5, 'B3', 'Booked', '2026-07-26 06:54:44'),
(65, 5, 'B2', 'Booked', '2026-07-26 06:54:44'),
(66, 5, 'A2', 'Booked', '2026-07-26 06:54:44'),
(67, 5, 'A1', 'Booked', '2026-07-26 06:54:44'),
(68, 5, 'B1', 'Booked', '2026-07-26 06:54:44'),
(69, 5, 'C1', 'Booked', '2026-07-26 06:54:44'),
(70, 5, 'C2', 'Booked', '2026-07-26 06:54:44'),
(71, 5, 'D1', 'Booked', '2026-07-26 06:54:44'),
(72, 5, 'D2', 'Booked', '2026-07-26 06:54:44'),
(73, 5, 'E4', 'Booked', '2026-07-26 06:54:44'),
(74, 5, 'E5', 'Booked', '2026-07-26 06:54:44'),
(75, 5, 'E6', 'Booked', '2026-07-26 06:54:44'),
(76, 5, 'E7', 'Booked', '2026-07-26 06:54:44'),
(77, 5, 'E8', 'Booked', '2026-07-26 06:54:44'),
(78, 4, 'E1', 'Booked', '2026-07-26 08:06:32'),
(79, 9, 'E1', 'Booked', '2026-07-26 08:08:34'),
(80, 9, 'E2', 'Booked', '2026-07-26 08:10:15');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `kata_sandi` varchar(255) NOT NULL,
  `role` enum('user','admin') DEFAULT 'user',
  `login_google` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `kata_sandi`, `role`, `login_google`) VALUES
(3, 'Administrator', 'admin@gmail.com', '$2y$10$azg/caC..iMaUicHNnCt9.fkXMNkujxaJxfL0aVOFXNPeAw0We6U6', 'admin', NULL),
(4, 'anggun tania', 'anggun@gmail.com', '$2y$10$DtuLywjEVlvdotO3FqMHkuC7.nOeMgz.9vWRrskpR.ShreNJUVIR.', 'user', 'false'),
(5, 'redita sulis', 'reditasulisc@gmail.com', '$2y$10$ahGQmXp7fVt/1hSa1HQkb.UPmuXxIMtU0iHsQREIQwhDU9/JKFymO', 'user', 'false');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`id_booking`),
  ADD KEY `id_film` (`id_film`),
  ADD KEY `id_schedule` (`id_schedule`),
  ADD KEY `id_user` (`id_user`);

--
-- Indexes for table `cast_film`
--
ALTER TABLE `cast_film`
  ADD PRIMARY KEY (`id_cast`),
  ADD KEY `id_film` (`id_film`);

--
-- Indexes for table `cinema`
--
ALTER TABLE `cinema`
  ADD PRIMARY KEY (`id_cinema`);

--
-- Indexes for table `film`
--
ALTER TABLE `film`
  ADD PRIMARY KEY (`id_film`);

--
-- Indexes for table `schedule`
--
ALTER TABLE `schedule`
  ADD PRIMARY KEY (`id_schedule`),
  ADD KEY `id_film` (`id_film`),
  ADD KEY `id_cinema` (`id_cinema`);

--
-- Indexes for table `seat_status`
--
ALTER TABLE `seat_status`
  ADD PRIMARY KEY (`id_status`),
  ADD KEY `id_schedule` (`id_schedule`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `id_booking` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `cast_film`
--
ALTER TABLE `cast_film`
  MODIFY `id_cast` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `cinema`
--
ALTER TABLE `cinema`
  MODIFY `id_cinema` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `film`
--
ALTER TABLE `film`
  MODIFY `id_film` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `schedule`
--
ALTER TABLE `schedule`
  MODIFY `id_schedule` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `seat_status`
--
ALTER TABLE `seat_status`
  MODIFY `id_status` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `booking`
--
ALTER TABLE `booking`
  ADD CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`id_film`) REFERENCES `film` (`id_film`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`id_schedule`) REFERENCES `schedule` (`id_schedule`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `booking_ibfk_3` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `cast_film`
--
ALTER TABLE `cast_film`
  ADD CONSTRAINT `cast_film_ibfk_1` FOREIGN KEY (`id_film`) REFERENCES `film` (`id_film`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `schedule`
--
ALTER TABLE `schedule`
  ADD CONSTRAINT `schedule_ibfk_1` FOREIGN KEY (`id_film`) REFERENCES `film` (`id_film`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `schedule_ibfk_2` FOREIGN KEY (`id_cinema`) REFERENCES `cinema` (`id_cinema`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `seat_status`
--
ALTER TABLE `seat_status`
  ADD CONSTRAINT `seat_status_ibfk_1` FOREIGN KEY (`id_schedule`) REFERENCES `schedule` (`id_schedule`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
