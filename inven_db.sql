-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 07:22 AM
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
-- Database: `inven_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `product_id` int(11) NOT NULL COMMENT 'รหัสสินค้า',
  `user_id` int(11) NOT NULL COMMENT 'รหัสผู้ใช้',
  `quantity` int(11) NOT NULL COMMENT 'จำนวนในตระกร้า',
  `price` float NOT NULL COMMENT 'ราคาขาย',
  `created_at` datetime NOT NULL COMMENT 'วันที่สร้าง',
  `updated_at` datetime NOT NULL COMMENT 'วันที่อัปเดต'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders_header`
--

CREATE TABLE `orders_header` (
  `orders_id` int(11) NOT NULL COMMENT 'รหัสใบเสร็จ',
  `user_id` int(11) NOT NULL COMMENT 'รหัสผู้ใช้',
  `name` varchar(100) NOT NULL COMMENT 'ชื่อผู้สั่งซื้อ',
  `phone_number` varchar(10) NOT NULL COMMENT 'เบอร์โทรศัพท์',
  `address` text NOT NULL COMMENT 'ข้อมูลที่อยู่',
  `shipment_method` varchar(100) NOT NULL COMMENT 'วิธีการขนส่ง',
  `shipping_cost` float NOT NULL COMMENT 'ค่าขนส่งสินค้า',
  `status` varchar(20) NOT NULL COMMENT 'สถานะการสั่งซื้อ',
  `created_at` datetime NOT NULL COMMENT 'วันที่สร้าง',
  `updated_at` datetime NOT NULL COMMENT 'วันที่อัปเดต'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders_line`
--

CREATE TABLE `orders_line` (
  `orders_id` int(11) NOT NULL COMMENT 'รหัสใบเสร็จ',
  `product_id` int(11) NOT NULL COMMENT 'รหัสสินค้า',
  `quantity` int(11) NOT NULL COMMENT 'จำนวนสั่งซื้อ',
  `price` float NOT NULL COMMENT 'ราคาสินค้า'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `product_id` int(11) NOT NULL COMMENT 'รหัสสินค้า',
  `name` varchar(100) NOT NULL COMMENT 'ชื่อสินค้า',
  `description` text NOT NULL COMMENT 'รายละเอียดสินค้า',
  `image` varchar(150) NOT NULL COMMENT 'รูปภาพสินค้า',
  `stock_remain` int(11) NOT NULL COMMENT 'สต๊อกคงเหลือ',
  `price` float NOT NULL COMMENT 'ราคาขาย',
  `created_at` datetime DEFAULT NULL COMMENT 'วันที่สร้าง',
  `updated_at` datetime DEFAULT NULL COMMENT 'วันที่อัปเดต'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL COMMENT 'รหัสผู้ใช้',
  `username` varchar(30) NOT NULL COMMENT 'ชื่อบัญชีผู้ใช้',
  `password` varchar(100) NOT NULL COMMENT 'รหัสผ่าน',
  `name` varchar(100) NOT NULL COMMENT 'ชื่อผู้ใช้งาน',
  `email` varchar(100) NOT NULL COMMENT 'อีเมล',
  `phone_number` varchar(10) NOT NULL COMMENT 'เบอร์โทรศัพท์',
  `role` varchar(30) NOT NULL COMMENT 'สิทธิ์บัญชีผู้ใช้',
  `created_at` datetime DEFAULT NULL COMMENT 'วันที่สร้าง',
  `updated_at` datetime DEFAULT NULL COMMENT 'วันที่อัปเดต'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `username`, `password`, `name`, `email`, `phone_number`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin', 'ผู้ดูแลระบบ', 'example@email.com', '', 'admin', NULL, NULL),
(4, 'Ratchapong', '674230008ฆ', 'รัชต์พงษ์ ตันติประสพลาภ', '674230008@webmail.npru.ac.th', '0618375333', 'customer', '2026-11-27 03:58:07', '2026-11-27 03:58:07'),
(5, 'Palmmi', 'Palm2548', 'รัชต์พงษ์ ตันติประสพลาภ', 'plamzatho@gmail.com', '0618375333', 'customer', '2026-11-27 03:59:13', '2026-11-27 03:59:13');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`product_id`,`user_id`);

--
-- Indexes for table `orders_header`
--
ALTER TABLE `orders_header`
  ADD PRIMARY KEY (`orders_id`);

--
-- Indexes for table `orders_line`
--
ALTER TABLE `orders_line`
  ADD PRIMARY KEY (`orders_id`,`product_id`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `orders_header`
--
ALTER TABLE `orders_header`
  MODIFY `orders_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'รหัสใบเสร็จ';

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'รหัสสินค้า', AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'รหัสผู้ใช้', AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
