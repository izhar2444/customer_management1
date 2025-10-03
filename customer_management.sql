-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Waktu pembuatan: 30 Sep 2025 pada 10.01
-- Versi server: 8.0.17
-- Versi PHP: 7.3.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `customer_management`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `auto_isolirs`
--

CREATE TABLE `auto_isolirs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mikrotik_id` bigint(20) UNSIGNED NOT NULL,
  `profile_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `script_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `schedule_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address_list_isolir` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activation_date` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `due_date` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment_unpayment` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comment_payment` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `nat_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nat_dst_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nat_src_address_list` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nat_dst_address_list` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proxy_access_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proxy_access_src_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proxy_access_action_data` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proxy_access_action` enum('redirect','deny','allow') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'deny',
  `firewall_filter_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `address_list_non_isolir` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `banks`
--

CREATE TABLE `banks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `billings`
--

CREATE TABLE `billings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_periode_id` bigint(20) UNSIGNED NOT NULL,
  `billing_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paket_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paket_price` int(11) NOT NULL,
  `created_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('BL','LS','PL') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'BL',
  `teller_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_time` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tax` int(11) DEFAULT NULL,
  `pay_later` timestamp NULL DEFAULT NULL,
  `receipt_id` int(11) DEFAULT NULL,
  `due_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `billing_periodes`
--

CREATE TABLE `billing_periodes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `year` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `month` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `billing_periodes`
--

INSERT INTO `billing_periodes` (`id`, `name`, `created_at`, `updated_at`, `year`, `month`) VALUES
(1, 'April 2025', '2025-04-12 11:46:21', '2025-04-12 11:46:21', '2025', 'April');

-- --------------------------------------------------------

--
-- Struktur dari tabel `customers`
--

CREATE TABLE `customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paket_id` bigint(20) UNSIGNED NOT NULL,
  `mikrotik_id` bigint(20) UNSIGNED NOT NULL,
  `internet_service` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_ppp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ppp_type_id` bigint(20) UNSIGNED DEFAULT NULL,
  `simpleque_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `simpleque_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_static` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mac_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `interface` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `arp_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address_list_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `contact` text COLLATE utf8mb4_unicode_ci,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `activation` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `primary_server` bigint(20) DEFAULT NULL,
  `discount` decimal(5,2) DEFAULT '0.00',
  `customer_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `activation_date` timestamp NULL DEFAULT NULL,
  `caller_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `customer_onts`
--

CREATE TABLE `customer_onts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `merk_ont` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_ont` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `port` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT '80',
  `mac_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `deleted_customers`
--

CREATE TABLE `deleted_customers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paket_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mikrotik_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `secret_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_ppp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ppp_type_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `contact` text COLLATE utf8mb4_unicode_ci,
  `activation_date` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `merk_routers`
--

CREATE TABLE `merk_routers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `midtrans`
--

CREATE TABLE `midtrans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `midtrans_merchant_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_client_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_server_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_sandbox_client_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_sandbox_server_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_is_production` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `midtrans`
--

INSERT INTO `midtrans` (`id`, `slug`, `name`, `midtrans_merchant_id`, `midtrans_client_key`, `midtrans_server_key`, `midtrans_sandbox_client_key`, `midtrans_sandbox_server_key`, `midtrans_is_production`, `disabled`, `created_at`, `updated_at`) VALUES
(1, 'midtrans', 'Midtrans', 'G876391808', 'Mid-client-0TpIM-WYxlA9oTgM', 'Mid-server-NbhqNOFUjeTuiAIvwOeLGSqT', 'SB-Mid-client-OJctP23rcfDNvXBX', 'SB-Mid-server-MeudQbURNGvukA9XI37xX3Ph', 'false', 'true', '2025-04-04 10:36:50', '2025-04-12 11:55:03');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_reset_tokens_table', 1),
(3, '2014_10_12_100000_create_password_resets_table', 1),
(4, '2019_08_19_000000_create_failed_jobs_table', 1),
(5, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(6, '2023_09_05_010440_create_permission_tables', 1),
(7, '2023_09_05_012746_create_mikrotiks_table', 1),
(8, '2023_09_05_012757_create_jobs_table', 1),
(9, '2023_09_05_012807_create_add_picture_to_users', 1),
(10, '2023_09_07_085135_create_ppp_types_table', 1),
(11, '2023_09_07_132721_create_pakets_table', 1),
(12, '2023_09_08_001126_create_billings_table', 1),
(13, '2023_09_11_113634_create_websystems_table', 1),
(14, '2023_09_16_065350_create_auto_isolirs_table', 1),
(15, '2023_09_25_032020_create_customer_onts_table', 1),
(16, '2023_09_25_043838_create_deleted_customers_table', 1),
(17, '2023_09_26_033541_create_routers_table', 1),
(18, '2023_10_10_064153_create_orders_table', 1),
(19, '2023_10_24_035129_update_v_1_0_7b', 1),
(20, '2023_10_29_230905_update_v_1_0_8b', 1),
(21, '2023_11_04_214802_create_ppp_profiles_table', 1),
(22, '2024_03_26_182426_update_v_1_0_9b', 1),
(23, '2024_11_04_113610_create_whatsapp_numbers_table', 1),
(24, '2024_11_04_113613_create_whatsapp_messages_table', 1),
(25, '2024_11_04_113616_create_whatsapp_gateways_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `mikrotiks`
--

CREATE TABLE `mikrotiks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `host` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `port` bigint(20) NOT NULL,
  `merk_router` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type_router` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `ros_version_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `mikrotiks`
--

INSERT INTO `mikrotiks` (`id`, `name`, `slug`, `host`, `username`, `password`, `port`, `merk_router`, `type_router`, `disabled`, `created_at`, `updated_at`, `ros_version_id`) VALUES
(1, 'Izi_point.net', 'izi-pointnet-zop8', '192.168.22.1', 'admin', 'imam2244', 8728, NULL, NULL, 'false', '2025-04-04 10:52:05', '2025-04-04 11:08:20', '1');

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `number` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `payment_status` enum('1','2','3','4') COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '1=menunggu pembayaran, 2=sudah dibayar, 3=kadaluarsa, 4=batal',
  `snap_token` varchar(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_id` bigint(20) UNSIGNED NOT NULL,
  `billing_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_time` timestamp NULL DEFAULT NULL,
  `pdf_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pakets`
--

CREATE TABLE `pakets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mikrotik_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `profile` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `price` int(11) NOT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'true',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pakets`
--

INSERT INTO `pakets` (`id`, `mikrotik_id`, `name`, `profile`, `slug`, `description`, `price`, `disabled`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'default', 'default', 'default-kycj', 'default', 0, 'false', '2025-04-04 11:09:42', '2025-04-04 11:09:42', NULL),
(2, 1, 'default-encryption', 'default-encryption', 'default-encryption-yn7n', 'default-encryption', 0, 'false', '2025-04-04 11:09:42', '2025-04-04 11:09:42', NULL),
(3, 1, 'paket 100Rb', 'default', 'paket-100rb-j15y', 'Profil 5M', 100000, 'false', '2025-04-04 11:17:46', '2025-04-04 11:18:07', NULL),
(4, 1, 'paket 5MB', 'paket 5MB', 'paket-5mb-abu0', 'paket 5MB', 100000, 'false', '2025-04-04 11:31:45', '2025-04-04 11:32:01', NULL),
(5, 1, '10MB_Bln', '10MB_Bln', '10mb-bln-bism', '10MB_Bln', 120000, 'false', '2025-04-15 16:02:05', '2025-04-15 16:03:10', NULL),
(6, 1, '5MB_bln', '5MB_bln', '5mb-bln-39fi', '5MB_bln', 75000, 'false', '2025-04-15 16:02:05', '2025-04-15 16:02:48', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `payment_gateways`
--

CREATE TABLE `payment_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `payment_gateways`
--

INSERT INTO `payment_gateways` (`id`, `name`, `slug`, `disabled`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Midtrans', 'midtrans', 'false', 'Midtrans Payment Gateway', '2025-04-04 10:36:51', '2025-04-04 10:36:51');

-- --------------------------------------------------------

--
-- Struktur dari tabel `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int(11) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `title`, `parent_id`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', NULL, 0, '2025-04-04 10:36:59', '2025-04-04 10:36:59'),
(2, 'is-admin', 'web', 'Is Admin', 1, '2025-04-04 10:37:01', '2025-04-04 10:37:01'),
(3, 'can-update', 'web', 'Can Update', 1, '2025-04-04 10:37:01', '2025-04-04 10:37:01'),
(4, 'Server', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(5, 'Role', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(6, 'Packet', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(7, 'PPP', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(8, 'User', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(9, 'Customer', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(10, 'Billing', 'web', NULL, 0, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(11, 'server-list', 'web', 'Server List', 4, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(12, 'server-create', 'web', 'Add Server', 4, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(13, 'server-edit', 'web', 'Edit Server', 4, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(14, 'server-delete', 'web', 'Delete Server', 4, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(15, 'role-list', 'web', 'Role List', 5, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(16, 'role-create', 'web', 'Create Role', 5, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(17, 'role-edit', 'web', 'Edit Role', 5, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(18, 'role-delete', 'web', 'Delete Role', 5, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(19, 'packet-list', 'web', 'Packet List', 6, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(20, 'packet-create', 'web', 'Add Packet', 6, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(21, 'packet-edit', 'web', 'Edit Packet', 6, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(22, 'packet-delete', 'web', 'Delete Packet', 6, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(23, 'secret-list', 'web', 'PPP Secret List', 7, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(24, 'secret-create', 'web', 'Add PPP Secret', 7, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(25, 'secret-edit', 'web', 'Edit PPP Secret', 7, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(26, 'secret-delete', 'web', 'Delete PPP Secret', 7, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(27, 'secret-disable', 'web', 'Disable/Enable PPP Secret', 7, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(28, 'user-list', 'web', 'User List', 8, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(29, 'user-create', 'web', 'Add User', 8, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(30, 'user-edit', 'web', 'Edit User', 8, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(31, 'user-delete', 'web', 'Delete User', 8, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(32, 'customer-list', 'web', 'Customer List', 9, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(33, 'customer-create', 'web', 'Add Customer', 9, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(34, 'customer-edit', 'web', 'Edit Customer', 9, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(35, 'customer-delete', 'web', 'Delete Customer', 9, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(36, 'billing-list', 'web', 'Billing List', 10, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(37, 'billing-create', 'web', 'Create Billing', 10, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(38, 'billing-edit', 'web', 'Edit Billing', 10, '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(39, 'billing-delete', 'web', 'Delete Billing', 10, '2025-04-04 10:37:51', '2025-04-04 10:37:51');

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `ppp_profiles`
--

CREATE TABLE `ppp_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `mikrotik_id` bigint(20) UNSIGNED NOT NULL,
  `profile_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `profile_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `local_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remote_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dns_server` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `use_ipv6` enum('no','yes','required','default') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'yes',
  `use_mpls` enum('no','yes','required','default') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `use_encryption` enum('no','yes','required','default') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `use_compression` enum('no','yes','default') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `max_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_download` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `min_download` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `burst_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `burst_download` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `burst_threshold_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `burst_threshold_download` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `burst_time_upload` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `burst_time_download` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` enum('1','2','3','4','5','6','7','8') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '8',
  `rasio_cir` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `session_timeout` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idle_timeout` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `only_one` enum('no','yes','default') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `insert_queue_before` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_queue` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `queue_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `script_on_up` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `script_on_down` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ppp_profiles`
--

INSERT INTO `ppp_profiles` (`id`, `mikrotik_id`, `profile_id`, `profile_name`, `local_address`, `remote_address`, `dns_server`, `use_ipv6`, `use_mpls`, `use_encryption`, `use_compression`, `max_upload`, `max_download`, `min_upload`, `min_download`, `burst_upload`, `burst_download`, `burst_threshold_upload`, `burst_threshold_download`, `burst_time_upload`, `burst_time_download`, `priority`, `rasio_cir`, `session_timeout`, `idle_timeout`, `only_one`, `insert_queue_before`, `parent_queue`, `queue_type`, `script_on_up`, `script_on_down`, `disabled`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'paket 5 mb', '192.168.44.1', '192.168.44.11', '8.8.8.8, 8.8.4.4', 'yes', 'default', 'default', 'default', '5M', '5M', '5000k', '5000k', NULL, NULL, NULL, NULL, NULL, NULL, '8', '1', NULL, NULL, 'default', 'default', 'none', 'none', NULL, NULL, 'false', '2025-04-04 11:15:19', '2025-04-04 11:15:19');

-- --------------------------------------------------------

--
-- Struktur dari tabel `ppp_types`
--

CREATE TABLE `ppp_types` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `ppp_types`
--

INSERT INTO `ppp_types` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'any', '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(2, 'async', '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(3, 'l2tp', '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(4, 'ovpn', '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(5, 'pppoe', '2025-04-04 10:37:51', '2025-04-04 10:37:51'),
(6, 'pptp', '2025-04-04 10:37:52', '2025-04-04 10:37:52'),
(7, 'sstp', '2025-04-04 10:37:52', '2025-04-04 10:37:52');

-- --------------------------------------------------------

--
-- Struktur dari tabel `receipts`
--

CREATE TABLE `receipts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `periode` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `billing_number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paket_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `paket_price` int(11) NOT NULL,
  `tax` int(11) DEFAULT NULL,
  `created_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `teller_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_time` timestamp NULL DEFAULT NULL,
  `payment_methode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `account_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_bank_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_account_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deposit_account_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'web', '2025-04-04 10:40:35', '2025-04-04 10:40:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `role_has_permissions`
--

INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(15, 1),
(16, 1),
(17, 1),
(18, 1),
(19, 1),
(20, 1),
(21, 1),
(22, 1),
(23, 1),
(24, 1),
(25, 1),
(26, 1),
(27, 1),
(28, 1),
(29, 1),
(30, 1),
(31, 1),
(32, 1),
(33, 1),
(34, 1),
(35, 1),
(36, 1),
(37, 1),
(38, 1),
(39, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `type_routers`
--

CREATE TABLE `type_routers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merk_router_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `server_type` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disabled` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `picture` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `disabled`, `created_at`, `updated_at`, `picture`) VALUES
(1, 'imam', 'izhar0487@gmail.com', NULL, '$2y$10$9MEpU0EsgPs5.kfcp4UxeeE0nwXeTpRxCUmfkIaWIXrB/K2jUVjnK', 'JwIwfKNR2qGNkgaruIusmrtKk8Wfp3RxVjUDr6DueRE4INNRwhLewo8hQY2Q', 'false', '2025-04-04 10:40:35', '2025-04-04 10:40:35', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `websystems`
--

CREATE TABLE `websystems` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cpanel_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `payment_gateway` enum('disable','enable') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'disable',
  `enable_tax` enum('false','true') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'false',
  `tax_rate` decimal(5,2) DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `postal_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'IDN',
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `customer_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `long_customer_code` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `websystems`
--

INSERT INTO `websystems` (`id`, `slug`, `title`, `version`, `cpanel_url`, `created_at`, `updated_at`, `payment_gateway`, `enable_tax`, `tax_rate`, `email`, `url`, `address`, `city`, `postal_code`, `country_code`, `phone`, `customer_code`, `long_customer_code`) VALUES
(1, 'websystem', 'Customer Management', '1.0.9b3', NULL, '2025-04-04 10:37:52', '2025-04-04 12:34:19', 'enable', 'false', NULL, NULL, NULL, NULL, NULL, NULL, 'IDN', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `whatsapp_gateways`
--

CREATE TABLE `whatsapp_gateways` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remaining_day` int(11) NOT NULL DEFAULT '1',
  `schedule_time` int(11) NOT NULL DEFAULT '10',
  `whatsapp_number_id` bigint(20) UNSIGNED DEFAULT NULL,
  `country_code` int(11) DEFAULT '62',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url_callback` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `api_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cert_file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disabled` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `whatsapp_gateways`
--

INSERT INTO `whatsapp_gateways` (`id`, `slug`, `name`, `remaining_day`, `schedule_time`, `whatsapp_number_id`, `country_code`, `description`, `url_callback`, `api_key`, `cert_file`, `disabled`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'gateway', 'WA Gateway', 2, 10, 1, 62, NULL, NULL, NULL, NULL, 1, '2025-04-04 10:37:52', '2025-04-04 13:12:36', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `whatsapp_messages`
--

CREATE TABLE `whatsapp_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `whatsapp_number_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `incoming_message` text COLLATE utf8mb4_unicode_ci,
  `reply_message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `disabled` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `whatsapp_messages`
--

INSERT INTO `whatsapp_messages` (`id`, `slug`, `whatsapp_number_id`, `name`, `incoming_message`, `reply_message`, `description`, `default`, `disabled`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'unknow_keyword', NULL, 'Unknow Keyword', 'unknow keyword', 'Mohon maaf, keywoard yang anda masukkan salah\n\nKeyword yang tersedia:\n%keywords%', 'Pesan yang dikirim saat pesan yang diterima tidak ada dalam keyword.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(2, 'payment', NULL, 'Pembayaran Lunas', 'payment', '*WindaNet*\n=======================================\nPelanggan WindaNet yang terhormat,\nBerikut kami sampaikan detail pembayaran anda:\n        \nAtas Nama : Bp/Ibu *%name%*\nCustomer-ID : %customer_id%\nAlamat : %address%\nNomor Tagihan: %billing_number%\nPaket Internet : *%paket%*\nPeriode : *%periode%*\nNominal : *%bill%*\nTeller : %teller%\nTanggal : %payment_time%\nMetode pembayaran: %payment_methode%\n           \n=======================================\nTerima kasih telah mempercayakan kebutuhan internetnya kepada kami. Kami berkomitmen untuk selalu memberikan yang terbaik untuk pelanggan.\nMohon maaf jika ada penulisan nama yang salah. Anda dapat menghubungi kami untuk pembetulan nama.\n=======================================', 'Pesan yang dikirim saat pelanggan melakukan pembayaran.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(3, 'unknow_customer', NULL, 'Non Customer', 'unknow customer', 'Mohon maaf, anda belum terdaftar sebagai customer kami.\nSilahkan menghubungi 086726455588 untuk proses registrasi.', 'Pesan yang dikirim bukan customer.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(4, 'unpayment', NULL, 'Unpayment', 'unpayment', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nMaaf telah terjadi kesalahan system.\n\nPembayaran anda:\nNomor Tagihan: *%billing_number%*\nJumlah: *%bill%*\n\nTelah dibatalkan.\n\nTerima kasih telah menggunakan layanan internet kami.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat admin melakukan pembatalan pembayaran.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(5, 'no_paket', NULL, 'Customer Dont Have Paket', 'no paket', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nSaat ini anda sudah terdaftar di sistem kami, namun belum mempunyai paket.\n\nJika anda ingin menggunakan layanan kami, silahkan hubungi 085726455588.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat pelanggan tidak memiliki paket internet.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(6, 'no_bill', NULL, 'No Bill', 'no bill', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nSaat ini anda belum memiliki tagihan.\n\nKami mengucapkan terima kasih karena anda tertib administrasi.\nIni sangat berguna untuk kemajuan kami dalam memperbaiki layanan.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat pelanggan tidak memiliki tagihan.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(7, 'warning_bill', NULL, 'Warning Due Date', 'warning bill', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\n%day% hari lagi adalah batas akhir pembayaran paket %paket-name% internet anda. Saat ini anda memiliki %count-bill% tagihan yang belum dibayar:\n\n%pakets%\n*Jumlah tagihan: %total-bill%*\n\nLakukan pembayaran sebelum jatuh tempo untuk menghindari isolir otomatis oleh system kami.\n\nTerima kasih telah menggunakan layanan internet kami.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim untuk memberitahukan bahwa tagihan mereka akan jatuh tempo.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(8, 'deadline_bill', NULL, 'Deadline Bill', 'warning bill', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nHari ini adalah batas akhir pembayaran paket %paket-name% internet anda. Saat ini anda memiliki %count-bill% tagihan yang belum dibayar:\n\n%pakets%\n*Jumlah tagihan: %total-bill%*\n\nSegera lakukan pembayaran sebelum jatuh tempo untuk menghindari isolir otomatis oleh system kami.\nAnda dapat melakukan pembayaran melalui:\n%account-bank%\nTerima kasih telah menggunakan layanan internet kami.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim untuk memberitahukan bahwa tagihan mereka sudah jatuh tempo.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(9, 'info_tagihan', NULL, 'Info Tagihan', 'info tagihan', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n        \nBerikut info tagihan anda.\n%bills%\nJumlah tagihan: %total-bills%\n        \nAnda dapat melakukan pembayaran melalui:\n%account-banks%\n        \nTerima kasih telah mempercayakan kebutuhan internet anda kepada kami.\n        \n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n        \n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat pelanggan melakukan pengecekan tagihan.', 0, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(10, 'info_paket', NULL, 'Info Paket', 'info paket', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n        \nBerikut kami sampaikan rincian paket anda:\n%pakets%\n        \nTerima kasih telah mempercayakan layanan internet anda kepada kami. Kami berkomitmen untuk selalu memberikan pelayanan yang terbaik.\n        \n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n        \n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat pelanggan melakukan pengecekan paket.', 0, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(11, 'disable_paket', NULL, 'Disable Paket', 'disable paket', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nPaket anda sudah dinon-aktifkan, kami tidak mengenakan biaya layanan selama paket anda dinon-aktifkan.\n\nInfo paket:\nPaket: *%paket_name%*\nStatus: *%status%*\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat paket di non-aktifkan.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(12, 'enable_paket', NULL, 'Enable Paket', 'disable paket', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nPaket anda sudah diaktifkan, selamat menikmati layanan internet kami kembali.\n\nInfo paket:\nPaket: *%paket_name%*\nTagihan: *%bill%* per bulan\nStatus: *%status%*\nTanggal Aktivasi: %activation_date%\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat paket di aktifkan.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(13, 'activation_paket', NULL, 'Activation Paket', 'activation paket', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nPaket anda sudah berhasil diaktivasi, selamat menikmati layanan internet dari kami.\n\nMasa berlaku: %periode%\nBatas bayar: Setiap tanggal %deadline%\nNama CS: %cs_name%\nContact: %cs_contact%\n\nJika terjadi kendala pada jaringan, silahkan hubungi CS kami.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat aktivasi paket.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(14, 'add_paket', NULL, 'Add Paket', 'add paket', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nPendaftaran paket berhasil, berikut info layanan paket anda:\n\nPaket: %paket_name%\nHarga: %paket_price%\n\nBiaya Langganan: %bill% per bulan\n\nsilahkan tunggu beberapa saat karna paket anda masih dalam proses aktivasi.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat penambahan paket customer.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(15, 'deactivation_customer', NULL, 'Deactivation Customer', 'deactivation customer', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n\nDengan berat hati kami menonaktifkan akun anda. Jika tidak keberatan, silahkan kirim masukkan anda untuk perbaikan pada layanan kami.\n\nTerima kasih telah menjadi pelanggan kami selama ini.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat customer di non-aktifkan.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(16, 'activation_customer', NULL, 'Activation Customer', 'activation customer', 'Yth. Bp/Ibu %name%,\n%address%\n\nAktivasi akun berhasil. Berikut detail informasi akun anda:\n\nNama: %name%\nAlamat: %address%\nCustomer ID: %customer_id%\nEmail: %email%\nCustomer Service: %customer_service%\n\nSimpan informasi ini untuk pengajuan layanan atau saat terjadi gangguan layanan.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat aktivasi customer.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(17, 'register_customer', NULL, 'Register Customer', 'register customer', 'Yth. Bp/Ibu %name%,\n%address%\n\nTerima kasih telah melakukan pendaftaran di sistem kami.\nBerikut layanan yang dapat anda pilih:\n\n%pakets%\n\nJika anda ingin menggunakan layanan kami, silahkan hubungi 085726455588.\n\n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n\n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat registrasi customer.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(18, 'create_new_bill', NULL, 'Create New bill', 'create new bill', 'Yth. Bp/Ibu %name%,\n%address%\nCustomer ID: %customer_id%\n        \nSaat ini anda sudah dapat membayar tagihan internet.\nBerikut rincian tagihan anda:\n\nPaket: %paket-name%\nTagihan: %bill%\nPeriode: %periode%\nJatuh tempo: %deadline%\n        \nAnda dapat melakukan pembayaran melalui:\n%account-banks%\n\nInformasikan kepada kami jika anda sudah melakukan pembayaran di nomor WA 085726455588.\nTerima kasih telah mempercayakan kebutuhan internet anda kepada kami.\n        \n*WindaNet*\nDk. Dukuh RT.02 RW.04 Tegalsari\nKec. Weru, Kab. Sukoharjo\n        \n*Pesan ini dikirim otomatis oleh system, anda tidak perlu membalasnya*', 'Pesan yang dikirim saat tagihan dibuat.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL),
(19, 'paylater', NULL, 'Pay Later', 'paylater', '*WindaNet*\n=======================================\nPelanggan WindaNet yang terhormat,\nBerikut kami sampaikan detail pembayaran mundur anda:\n        \nAtas Nama : Bp/Ibu *%name%*\nCustomer-ID : %customer_id%\nAlamat : %address%\nNomor Tagihan: %billing_number%\nPaket Internet : *%paket%*\nPeriode : *%periode%*\nNominal : *%bill%*\nTeller : %teller%\nMetode pembayaran: *%payment_methode%*\nJatuh Tempo: *%paylater%*\n           \n=======================================\nTerima kasih telah mempercayakan kebutuhan internetnya kepada kami. Kami berkomitmen untuk selalu memberikan yang terbaik untuk pelanggan.\nMohon maaf jika ada penulisan nama yang salah. Anda dapat menghubungi kami untuk pembetulan nama.\n=======================================', 'Pesan yang dikirim saat permintaan pay later.', 1, 0, '2025-04-04 10:37:52', '2025-04-04 10:37:52', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `whatsapp_numbers`
--

CREATE TABLE `whatsapp_numbers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `webhook_client_header` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `webhook_client_secret` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `disabled` tinyint(1) NOT NULL DEFAULT '0',
  `default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `whatsapp_numbers`
--

INSERT INTO `whatsapp_numbers` (`id`, `slug`, `name`, `number`, `webhook_client_header`, `webhook_client_secret`, `description`, `disabled`, `default`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'jrbdi', 'Muhammad Kholid', '6289671627783', 'Griyanet-Signature', 'CMszAzzsTsBA8C2', 'oner', 0, 0, '2025-04-04 13:10:52', '2025-04-04 13:10:52', NULL);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `auto_isolirs`
--
ALTER TABLE `auto_isolirs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auto_isolirs_mikrotik_id_foreign` (`mikrotik_id`);

--
-- Indeks untuk tabel `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `billings`
--
ALTER TABLE `billings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `billings_billing_periode_id_foreign` (`billing_periode_id`),
  ADD KEY `billings_customer_id_foreign` (`customer_id`);

--
-- Indeks untuk tabel `billing_periodes`
--
ALTER TABLE `billing_periodes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `billing_periodes_name_unique` (`name`);

--
-- Indeks untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `customers_slug_unique` (`slug`),
  ADD UNIQUE KEY `customers_email_unique` (`email`),
  ADD UNIQUE KEY `customers_customer_id_unique` (`customer_id`),
  ADD KEY `customers_paket_id_foreign` (`paket_id`),
  ADD KEY `customers_mikrotik_id_foreign` (`mikrotik_id`),
  ADD KEY `customers_ppp_type_id_foreign` (`ppp_type_id`);

--
-- Indeks untuk tabel `customer_onts`
--
ALTER TABLE `customer_onts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `customer_onts_customer_id_foreign` (`customer_id`);

--
-- Indeks untuk tabel `deleted_customers`
--
ALTER TABLE `deleted_customers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `merk_routers`
--
ALTER TABLE `merk_routers`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `midtrans`
--
ALTER TABLE `midtrans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `midtrans_slug_unique` (`slug`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `mikrotiks`
--
ALTER TABLE `mikrotiks`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indeks untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_customer_id_foreign` (`customer_id`),
  ADD KEY `orders_billing_id_foreign` (`billing_id`);

--
-- Indeks untuk tabel `pakets`
--
ALTER TABLE `pakets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pakets_slug_unique` (`slug`),
  ADD KEY `pakets_mikrotik_id_foreign` (`mikrotik_id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `payment_gateways`
--
ALTER TABLE `payment_gateways`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_gateways_slug_unique` (`slug`);

--
-- Indeks untuk tabel `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indeks untuk tabel `ppp_profiles`
--
ALTER TABLE `ppp_profiles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ppp_profiles_mikrotik_id_foreign` (`mikrotik_id`);

--
-- Indeks untuk tabel `ppp_types`
--
ALTER TABLE `ppp_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ppp_types_name_unique` (`name`);

--
-- Indeks untuk tabel `receipts`
--
ALTER TABLE `receipts`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indeks untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indeks untuk tabel `type_routers`
--
ALTER TABLE `type_routers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `type_routers_merk_router_id_foreign` (`merk_router_id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indeks untuk tabel `websystems`
--
ALTER TABLE `websystems`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `websystems_slug_unique` (`slug`);

--
-- Indeks untuk tabel `whatsapp_gateways`
--
ALTER TABLE `whatsapp_gateways`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `whatsapp_gateways_slug_unique` (`slug`),
  ADD KEY `whatsapp_gateways_whatsapp_number_id_foreign` (`whatsapp_number_id`);

--
-- Indeks untuk tabel `whatsapp_messages`
--
ALTER TABLE `whatsapp_messages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `whatsapp_messages_slug_unique` (`slug`),
  ADD KEY `whatsapp_messages_whatsapp_number_id_foreign` (`whatsapp_number_id`);

--
-- Indeks untuk tabel `whatsapp_numbers`
--
ALTER TABLE `whatsapp_numbers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `whatsapp_numbers_slug_unique` (`slug`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `auto_isolirs`
--
ALTER TABLE `auto_isolirs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `banks`
--
ALTER TABLE `banks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `billings`
--
ALTER TABLE `billings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `billing_periodes`
--
ALTER TABLE `billing_periodes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `customers`
--
ALTER TABLE `customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `customer_onts`
--
ALTER TABLE `customer_onts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `deleted_customers`
--
ALTER TABLE `deleted_customers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `merk_routers`
--
ALTER TABLE `merk_routers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `midtrans`
--
ALTER TABLE `midtrans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT untuk tabel `mikrotiks`
--
ALTER TABLE `mikrotiks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pakets`
--
ALTER TABLE `pakets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `payment_gateways`
--
ALTER TABLE `payment_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `ppp_profiles`
--
ALTER TABLE `ppp_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `ppp_types`
--
ALTER TABLE `ppp_types`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `receipts`
--
ALTER TABLE `receipts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `type_routers`
--
ALTER TABLE `type_routers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `websystems`
--
ALTER TABLE `websystems`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `whatsapp_gateways`
--
ALTER TABLE `whatsapp_gateways`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `whatsapp_messages`
--
ALTER TABLE `whatsapp_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `whatsapp_numbers`
--
ALTER TABLE `whatsapp_numbers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `auto_isolirs`
--
ALTER TABLE `auto_isolirs`
  ADD CONSTRAINT `auto_isolirs_mikrotik_id_foreign` FOREIGN KEY (`mikrotik_id`) REFERENCES `mikrotiks` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `billings`
--
ALTER TABLE `billings`
  ADD CONSTRAINT `billings_billing_periode_id_foreign` FOREIGN KEY (`billing_periode_id`) REFERENCES `billing_periodes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `billings_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `customers`
--
ALTER TABLE `customers`
  ADD CONSTRAINT `customers_mikrotik_id_foreign` FOREIGN KEY (`mikrotik_id`) REFERENCES `mikrotiks` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `customers_paket_id_foreign` FOREIGN KEY (`paket_id`) REFERENCES `pakets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `customers_ppp_type_id_foreign` FOREIGN KEY (`ppp_type_id`) REFERENCES `ppp_types` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `customer_onts`
--
ALTER TABLE `customer_onts`
  ADD CONSTRAINT `customer_onts_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_billing_id_foreign` FOREIGN KEY (`billing_id`) REFERENCES `billings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `pakets`
--
ALTER TABLE `pakets`
  ADD CONSTRAINT `pakets_mikrotik_id_foreign` FOREIGN KEY (`mikrotik_id`) REFERENCES `mikrotiks` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `ppp_profiles`
--
ALTER TABLE `ppp_profiles`
  ADD CONSTRAINT `ppp_profiles_mikrotik_id_foreign` FOREIGN KEY (`mikrotik_id`) REFERENCES `mikrotiks` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `type_routers`
--
ALTER TABLE `type_routers`
  ADD CONSTRAINT `type_routers_merk_router_id_foreign` FOREIGN KEY (`merk_router_id`) REFERENCES `merk_routers` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `whatsapp_gateways`
--
ALTER TABLE `whatsapp_gateways`
  ADD CONSTRAINT `whatsapp_gateways_whatsapp_number_id_foreign` FOREIGN KEY (`whatsapp_number_id`) REFERENCES `whatsapp_numbers` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `whatsapp_messages`
--
ALTER TABLE `whatsapp_messages`
  ADD CONSTRAINT `whatsapp_messages_whatsapp_number_id_foreign` FOREIGN KEY (`whatsapp_number_id`) REFERENCES `whatsapp_numbers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
