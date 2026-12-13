-- =====================================================
-- DATABASE CRYPTOVA
-- Untuk website enkripsi teks dan file berbasis PHP + MySQL
-- =====================================================

CREATE DATABASE IF NOT EXISTS `db_enkripsi`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `db_enkripsi`;

CREATE TABLE IF NOT EXISTS `data_enkripsi` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `jenis` ENUM('teks', 'file') NOT NULL,
  `judul` VARCHAR(255) NOT NULL,
  `konten_teks` LONGTEXT DEFAULT NULL,
  `nama_file_asli` VARCHAR(255) DEFAULT NULL,
  `nama_file_enkripsi` VARCHAR(255) DEFAULT NULL,
  `mime_type` VARCHAR(150) DEFAULT NULL,
  `iv` VARCHAR(64) NOT NULL,
  `download_token` CHAR(64) DEFAULT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_download_token` (`download_token`),
  KEY `idx_jenis` (`jenis`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;
