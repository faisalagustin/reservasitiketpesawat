-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 16, 2025 at 11:05 AM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `reservasi_pesawat`
--

-- --------------------------------------------------------

--
-- Table structure for table `kursi`
--

CREATE TABLE `kursi` (
  `kursi_id` int NOT NULL,
  `penerbangan_id` int DEFAULT NULL,
  `nomor_kursi` varchar(10) DEFAULT NULL,
  `status_kursi` enum('Available','Booked') DEFAULT 'Available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `pembayaran_id` int NOT NULL,
  `reservasi_id` int DEFAULT NULL,
  `metode_pembayaran` enum('Transfer','Kartu Kredit','E-Wallet') DEFAULT NULL,
  `jumlah_bayar` decimal(12,2) DEFAULT NULL,
  `tanggal_bayar` datetime DEFAULT CURRENT_TIMESTAMP,
  `status_pembayaran` enum('Pending','Paid','Failed') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembayaran`
--

INSERT INTO `pembayaran` (`pembayaran_id`, `reservasi_id`, `metode_pembayaran`, `jumlah_bayar`, `tanggal_bayar`, `status_pembayaran`) VALUES
(1, 1, 'Transfer', '1500000.00', '2025-09-25 13:08:16', 'Paid');

-- --------------------------------------------------------

--
-- Table structure for table `penerbangan`
--

CREATE TABLE `penerbangan` (
  `penerbangan_id` int NOT NULL,
  `kode_penerbangan` varchar(20) DEFAULT NULL,
  `asal` varchar(100) DEFAULT NULL,
  `tujuan` varchar(100) DEFAULT NULL,
  `tanggal_keberangkatan` date DEFAULT NULL,
  `waktu_keberangkatan` time DEFAULT NULL,
  `waktu_tiba` time DEFAULT NULL,
  `maskapai` varchar(100) DEFAULT NULL,
  `harga_tiket` decimal(12,2) DEFAULT NULL,
  `kapasitas_kursi` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penerbangan`
--

INSERT INTO `penerbangan` (`penerbangan_id`, `kode_penerbangan`, `asal`, `tujuan`, `tanggal_keberangkatan`, `waktu_keberangkatan`, `waktu_tiba`, `maskapai`, `harga_tiket`, `kapasitas_kursi`) VALUES
(1, 'GA123', 'Jakarta', 'Bali', '2025-10-01', '08:00:00', '10:00:00', 'Garuda Indonesia', '1500000.00', 120);

-- --------------------------------------------------------

--
-- Table structure for table `penumpang`
--

CREATE TABLE `penumpang` (
  `penumpang_id` int NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `alamat` text,
  `tanggal_lahir` date DEFAULT NULL,
  `no_passport` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `penumpang`
--

INSERT INTO `penumpang` (`penumpang_id`, `nama`, `email`, `password`, `no_telp`, `alamat`, `tanggal_lahir`, `no_passport`) VALUES
(1, 'Faisal Agustin', 'faisal@example.com', '', '08123456789', 'Jakarta', '2000-01-01', 'A12345678'),
(3, 'isal2', 'isal2@gmail.com', '$2y$10$OKdcmcHip7q4VrIzwyO6HulqJ4STYFZK.2GcyL8H0DSNM2piH.jJm', '0895385847780', 'cimpaeun', '2025-09-25', '1234567890'),
(4, 'sall', 'sall@gmail.com', '$2y$10$LiMCj.rJXXqcUArDcFF5m.Uk8RUfBEoS4JSoyWIx6MgyiCdBOAACy', '08953858477801', 'w', '2025-10-02', '12345678901'),
(5, 'salls', 'isals@gmail.com', '$2y$10$OnWNfvLsefXvBnENgL4Wfuu640os/TJYnWh8jpMWMgRuwFGcG.ZMK', '08953858477802', 'sdasdasdas', '2025-10-01', '12345678903');

-- --------------------------------------------------------

--
-- Table structure for table `reservasi`
--

CREATE TABLE `reservasi` (
  `reservasi_id` int NOT NULL,
  `penumpang_id` int DEFAULT NULL,
  `penerbangan_id` int DEFAULT NULL,
  `tanggal_reservasi` datetime DEFAULT CURRENT_TIMESTAMP,
  `status_reservasi` enum('Pending','Confirmed','Canceled') DEFAULT 'Pending',
  `kode_booking` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reservasi`
--

INSERT INTO `reservasi` (`reservasi_id`, `penumpang_id`, `penerbangan_id`, `tanggal_reservasi`, `status_reservasi`, `kode_booking`) VALUES
(1, 1, 1, '2025-09-25 13:08:16', 'Confirmed', 'BOOK12345'),
(3, 1, 1, '2025-09-25 13:17:54', 'Confirmed', 'BOOK7601'),
(4, 1, 1, '2025-09-25 13:18:02', 'Confirmed', 'BOOK3057'),
(5, 1, 1, '2025-09-25 13:40:38', 'Confirmed', 'BOOK3873'),
(6, 1, 1, '2025-09-25 13:40:53', 'Confirmed', 'BOOK4190'),
(10, 1, 1, '2025-09-25 13:55:18', 'Confirmed', 'BOOK2007'),
(11, 3, 1, '2025-09-25 14:13:23', 'Confirmed', 'BOOK2620'),
(12, 5, 1, '2025-10-02 10:53:40', 'Confirmed', 'BOOK9250'),
(13, 5, 1, '2025-10-02 10:59:42', 'Confirmed', 'BOOK2390');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `nama_lengkap` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama_lengkap`, `email`, `password`, `created_at`) VALUES
(1, 'isal', 'isal@gmail.com', '$2y$10$AqDP4DlaSM7l/Y5qmvwB9efIohcppRCzoIgdypiSfvHvEOPxbUGF2', '2025-09-25 06:50:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `kursi`
--
ALTER TABLE `kursi`
  ADD PRIMARY KEY (`kursi_id`),
  ADD KEY `penerbangan_id` (`penerbangan_id`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`pembayaran_id`),
  ADD KEY `reservasi_id` (`reservasi_id`);

--
-- Indexes for table `penerbangan`
--
ALTER TABLE `penerbangan`
  ADD PRIMARY KEY (`penerbangan_id`),
  ADD UNIQUE KEY `kode_penerbangan` (`kode_penerbangan`);

--
-- Indexes for table `penumpang`
--
ALTER TABLE `penumpang`
  ADD PRIMARY KEY (`penumpang_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `reservasi`
--
ALTER TABLE `reservasi`
  ADD PRIMARY KEY (`reservasi_id`),
  ADD UNIQUE KEY `kode_booking` (`kode_booking`),
  ADD KEY `penumpang_id` (`penumpang_id`),
  ADD KEY `penerbangan_id` (`penerbangan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `kursi`
--
ALTER TABLE `kursi`
  MODIFY `kursi_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `pembayaran_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `penerbangan`
--
ALTER TABLE `penerbangan`
  MODIFY `penerbangan_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `penumpang`
--
ALTER TABLE `penumpang`
  MODIFY `penumpang_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `reservasi`
--
ALTER TABLE `reservasi`
  MODIFY `reservasi_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `kursi`
--
ALTER TABLE `kursi`
  ADD CONSTRAINT `kursi_ibfk_1` FOREIGN KEY (`penerbangan_id`) REFERENCES `penerbangan` (`penerbangan_id`);

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_ibfk_1` FOREIGN KEY (`reservasi_id`) REFERENCES `reservasi` (`reservasi_id`);

--
-- Constraints for table `reservasi`
--
ALTER TABLE `reservasi`
  ADD CONSTRAINT `reservasi_ibfk_1` FOREIGN KEY (`penumpang_id`) REFERENCES `penumpang` (`penumpang_id`),
  ADD CONSTRAINT `reservasi_ibfk_2` FOREIGN KEY (`penerbangan_id`) REFERENCES `penerbangan` (`penerbangan_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
