-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 05, 2026 at 12:14 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pemesanan_makanan`
--

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id_menu` int(11) NOT NULL,
  `nama_menu` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `gambar_url` varchar(255) DEFAULT NULL,
  `category` varchar(50) DEFAULT 'Lainnya'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id_menu`, `nama_menu`, `harga`, `deskripsi`, `gambar_url`, `category`) VALUES
(1, 'Ayam Geprek Komplit', 20000, 'Nasi dengan ayam geprek, sambal, dan lalapan segar', 'http://10.147.6.25/food_api/images/ayamgeprekkomplit.jpg', 'Food'),
(2, 'Es Teh Manis Jumbo', 8000, 'Minuman teh manis disajikan dingin dengan es', 'http://10.147.6.25/food_api/images/estehmanisjumbo.jpg', 'Minuman'),
(3, 'Nasi Goreng Komplit', 20000, 'Nasi goreng spesial dengan telur mata sapi', 'http://10.147.6.25/food_api/images/NasiGorengKomplit.jpg', 'Food'),
(4, 'Nasi Goreng Biasa', 15000, 'Nasi goreng klasik dengan rasa rumahan yang selalu cocok di lidah', 'http://10.147.6.25/food_api/images/NasiGorengBiasa.jpg', 'Food'),
(5, 'Dimsum Mentai', 18000, 'Dimsum juicy disiram saus mentai creamy yang bikin nagih di setiap gigitan', 'http://10.147.6.25/food_api/images/DimsumMentai.jpg', 'JunkFood'),
(6, 'Dimsum Biasa', 15000, 'Dimsum lembut dengan isian gurih, cocok buat cemal-cemil atau temen ngopi santai', 'http://10.147.6.25/food_api/images/DimsumBiasa.jpg', 'JunkFood'),
(7, 'Americano', 10000, 'Kopi hitam simpel tapi berkelas. Pahitnya mantap, bikin melek dan fokus seharian', 'http://10.147.6.25/food_api/images/Americano.jpg', 'Coffee'),
(8, 'Es Kopi Coklat', 10000, 'Perpaduan kopi dan coklat yang manis, creamy, dan adem. Favorit semua kalangan!', 'http://10.147.6.25/food_api/images/EsKopiCoklat.jpg', 'Coffee'),
(9, 'Indomie Goreng Telur', 13000, 'Indomie goreng klasik plus telur, simple tapi selalu bikin kangen', 'http://10.147.6.25/food_api/images/IndomieGorengTelur.jpg', 'JunkFood'),
(10, 'Indomie Kuah Telur', 13000, 'Kuah hangat gurih dengan telur, cocok buat nemenin malam atau hujan', 'http://10.147.6.25/food_api/images/IndomieKuahTelur.jpg', 'JunkFood'),
(11, 'Kopi Gula Aren', 15000, 'Kopi susu dengan manis alami gula aren. Lembut, wangi, dan nggak bikin enek', 'http://10.147.6.25/food_api/images/KopiGulaAren.jpg', 'Coffee'),
(12, 'Kopi Hitam', 5000, 'Kopi hitam asli tanpa kompromi. Strong, pahit, dan berkarakter', 'http://10.147.6.25/food_api/images/KopiHitam.jpg', 'Coffee'),
(13, 'Mie Goreng Special', 12000, 'Mie goreng dengan topping ekstra, rasanya lebih rame dan lebih puas', 'http://10.147.6.25/food_api/images/MieGorengSpecial.jpg', 'JunkFood'),
(14, 'Mix Platte', 15000, 'Paket komplit berisi aneka camilan favorit. Pas buat sharing atau laper barengan', 'http://10.147.6.25/food_api/images/MixPlatte.jpg', 'Makanan Ringan'),
(15, 'Pisang Goreng', 12000, 'Pisang goreng renyah di luar, lembut di dalam. Cemilan wajib segala suasana', 'http://10.147.6.25/food_api/images/PisangGoreng.jpg', 'Makanan Ringan'),
(16, 'Roti Bakar', 12000, 'Roti bakar hangat dengan topping manis favorit, pas buat temen nongkrong', 'http://10.147.6.25/food_api/images/RotiBakar.jpg', 'Makanan Ringan'),
(17, 'Es Cincau Hijau', 8000, 'Minuman segar dengan cincau hijau kenyal dan manis yang pas. Adem, ringan, dan bikin seger maksimal', 'http://10.147.6.25/food_api/images/EsCincauHijau.jpg', 'Minuman'),
(18, 'Burger', 10000, 'Roti lembut berisi daging juicy dan saus spesial. Praktis, nagih, dan bikin kenyang', 'http://10.147.6.25/food_api/images/Burger.jpg', 'JunkFood'),
(19, 'Topokki', 12000, 'Kue beras Korea dengan saus pedas manis yang gurih. Kenyal, pedas, dan bikin ketagihan', 'http://10.147.6.25/food_api/images/Topokki.jpg', 'JunkFood'),
(20, 'Sushi', 15000, 'Gulungan nasi dan isian segar dengan rasa khas Jepang. Simple, fresh, dan elegan', 'http://10.147.6.25/food_api/images/Sushi.jpg', 'JunkFood'),
(21, 'Ramen', 20000, 'Mie khas Jepang dengan kuah gurih dan topping lengkap. Hangat, nikmat, dan bikin puas', 'http://10.147.6.25/food_api/images/Ramen.jpg', 'JunkFood'),
(22, 'Mochi', 10000, 'Cemilan kenyal dengan isian manis di dalam. Lembut, legit, dan cocok buat dessert', 'http://10.147.6.25/food_api/images/Mochi.jpg', 'Makanan Ringan'),
(23, 'Hotdog', 12000, 'Sosis panggang di dalam roti lembut dengan saus favorit. Simple tapi selalu enak', 'http://10.147.6.25/food_api/images/Hotdog.jpg', 'JunkFood'),
(24, 'Siomay', 12000, 'Siomay gurih disiram bumbu kacang khas. Cocok buat camilan atau makan ringan', 'http://10.147.6.25/food_api/images/Siomay.jpg', 'JunkFood'),
(25, 'Spagetti', 12000, 'Pasta dengan saus lezat dan bumbu meresap. Rasanya pas, bikin kenyang dan happy', 'http://10.147.6.25/food_api/images/Spagetti.jpg', 'JunkFood'),
(26, 'Nasi Ayam Katsu', 20000, 'Ayam katsu crispy disajikan dengan nasi hangat dan saus spesial. Renyah, gurih, dan mantap', 'http://10.147.6.25/food_api/images/NasiAyamKatsu.jpg', 'Food'),
(27, 'Seblak Biasa ', 12000, 'Seblak dengan kerupuk kenyal dan kuah pedas gurih. Simple tapi nagih!', 'http://10.147.6.25/food_api/images/seblakbiasa.jpg', 'JunkFood'),
(28, 'Seblak Seafood', 15000, 'Seblak pedas dengan topping seafood segar. Gurih, pedas, dan makin mantap', 'http://10.147.6.25/food_api/images/seblakseafood.jpg', 'JunkFood'),
(29, 'Seblak Komplit', 17000, 'Seblak paling lengkap dengan aneka topping. Pedasnya nampol, porsinya puas', 'http://10.147.6.25/food_api/images/seblakkomplit.jpg', 'JunkFood'),
(30, 'mie ayam komplit', 15000, 'mie ayam komplit dengan daging', 'http://10.147.6.25/food_api/images/694ba42ab04f90.91427984.jpg', 'Lainnya'),
(31, 'mie ayam', 10000, 'mie ayam bangladesh', 'http://10.147.6.25/food_api/images/694bac00da0007.60738018.jpg', 'Lainnya');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id_order` int(11) NOT NULL,
  `id_user` int(11) DEFAULT NULL,
  `nama_pemesan` varchar(100) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `tanggal_order` datetime DEFAULT current_timestamp(),
  `total_harga` int(11) NOT NULL,
  `payment_method` varchar(50) NOT NULL DEFAULT 'Cash on Delivery',
  `status` varchar(50) DEFAULT 'pending',
  `payment_proof_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id_order`, `id_user`, `nama_pemesan`, `no_hp`, `alamat`, `tanggal_order`, `total_harga`, `payment_method`, `status`, `payment_proof_url`) VALUES
(61, 6, 'kevin sanjaya', '086727392927', 'villa mutiara gading 3 blok A1/no.23', '2025-12-24 15:59:04', 115000, 'QRIS', 'selesai', 'proof_61_1766566785.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id_item` int(11) NOT NULL,
  `id_order` int(11) DEFAULT NULL,
  `id_menu` int(11) DEFAULT NULL,
  `qty` int(11) NOT NULL,
  `harga_satuan` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id_item`, `id_order`, `id_menu`, `qty`, `harga_satuan`) VALUES
(61, 61, 29, 4, 17000),
(62, 61, 17, 4, 8000);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id_user` int(11) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `password`, `created_at`) VALUES
(1, 'Muhammad Hafiz Fassya', 'ubharajaya123@gmail.com', '$2y$10$RoyuKvK9Qr4Vd74UKhnTNuCrI5U2b0w9HrgcGTBUSbejcDuNTTf.u', '2025-12-17 21:23:11'),
(2, 'awang hacker', 'awang123@gmail.com', '$2y$10$PO2PXwFJlfIFlKSj/UOf.Ofe/flyntmIokqP0pJGH9SJKu3Hd/T8S', '2025-12-23 21:59:57'),
(3, 'bian', '1@gmail.com', '$2y$10$3bEspp.a/r59sRxgg8DZ2u1RKjXQJHMA1LzRun4XTu6idCcZqwjRi', '2025-12-24 00:26:32'),
(4, 'pis', 'pis@gmail.com', '$2y$10$UHTcIF7dve9w0l5C1LVJ4.htZsYg1.rAabB0VztfLT8A5XuzKMwHy', '2025-12-24 15:31:09'),
(5, 'ajeng', 'ajengcatik@gmail.com', '$2y$10$QMpDLYgrG5YwTT1h6q0b5eat1bdvhHxy/8QBXu7/3ricabhzaYhGG', '2025-12-24 15:47:34'),
(6, 'kevin sanjaya', 'kevin123@gmail.com', '$2y$10$znnI0MeDz.TAXgCnQ1atm.3LnZBM3vVENiMAi7lIskAMeilFGgHZS', '2025-12-24 15:56:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id_menu`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id_order`),
  ADD KEY `fk_user_id` (`id_user`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id_item`),
  ADD KEY `id_order` (`id_order`),
  ADD KEY `id_menu` (`id_menu`);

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
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id_menu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id_order` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id_item` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`id_order`) REFERENCES `orders` (`id_order`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`id_menu`) REFERENCES `menus` (`id_menu`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
