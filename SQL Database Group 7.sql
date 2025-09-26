-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 20, 2024 at 11:16 AM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.1.17

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `AOL_Database`
--

-- --------------------------------------------------------

--
-- Table structure for table `Customer`
--

CREATE TABLE `Customer` (
  `CustomerID` char(5) NOT NULL,
  `CustomerName` varchar(50) NOT NULL,
  `CustomerAddress` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Customer`
--

INSERT INTO `Customer` (`CustomerID`, `CustomerName`, `CustomerAddress`) VALUES
('C001', 'Alice Johnson', '123 Oak St, Springfield'),
('C002', 'Bob Carter', '456 Pine Ave, Metropolis'),
('C003', 'Charlie Evans', '789 Maple Rd, Centerville'),
('C004', 'Diane Baker', '321 Birch Blvd, Lakeside'),
('C005', 'Fred Wright', '987 Willow Ln, Midtown'),
('C006', 'Eva Green', '654 Elm St, Hillsborough'),
('C007', 'Jane Reed', '333 Aspen Way, Crestwood'),
('C008', 'Ian Foster', '222 Walnut St, Greenwood'),
('C009', 'Laura Webb', '555 Poplar Dr, Willowtown'),
('C010', 'Karen Hughes', '444 Cypress Ln, Fairview'),
('C011', 'Helen Miller', '111 Spruce Ct, Brookside'),
('C012', 'Gary Cooper', '543 Cedar Rd, Riverwood');

-- --------------------------------------------------------

--
-- Table structure for table `OrderDetails`
--

CREATE TABLE `OrderDetails` (
  `OrderID` int(10) NOT NULL,
  `ProductID` varchar(5) NOT NULL,
  `Quantity` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `OrderDetails`
--

INSERT INTO `OrderDetails` (`OrderID`, `ProductID`, `Quantity`) VALUES
(1001, 'P101', 2),
(1001, 'P102', 1),
(1002, 'P103', 1),
(1002, 'P104', 3),
(1003, 'P105', 1),
(1004, 'P106', 2),
(1004, 'P107', 1),
(1005, 'P108', 1),
(1006, 'P109', 2),
(1007, 'P103', 1),
(1008, 'P110', 1),
(1009, 'P105', 1),
(1010, 'P111', 2),
(1011, 'P112', 1),
(1011, 'P113', 1),
(1012, 'P106', 1),
(1013, 'P108', 3),
(1014, 'P109', 1),
(1015, 'P107', 2),
(1016, 'P114', 1),
(1017, 'P110', 1),
(1018, 'P103', 1),
(1019, 'P101', 1),
(1020, 'P112', 2);

-- --------------------------------------------------------

--
-- Table structure for table `Orders`
--

CREATE TABLE `Orders` (
  `OrderID` int(10) NOT NULL,
  `CustomerID` char(5) NOT NULL,
  `OrderDate` date NOT NULL,
  `ShipmentMethod` varchar(10) NOT NULL,
  `ShipmentDate` date NOT NULL,
  `ShipmentCost` int(10) NOT NULL,
  `PaymentStatus` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Orders`
--

INSERT INTO `Orders` (`OrderID`, `CustomerID`, `OrderDate`, `ShipmentMethod`, `ShipmentDate`, `ShipmentCost`, `PaymentStatus`) VALUES
(1001, 'C001', '2005-01-24', 'Air', '2006-01-24', 20, 'Paid'),
(1002, 'C002', '2007-01-24', 'Ground', '2010-01-24', 10, 'Pending'),
(1003, 'C003', '2009-01-24', 'Sea', '2020-01-24', 15, 'Paid'),
(1004, 'C004', '2011-01-24', 'Ground', '2014-01-24', 10, 'Paid'),
(1005, 'C001', '2015-01-24', 'Ground', '2018-01-24', 10, 'Pending'),
(1006, 'C005', '2017-01-24', 'Air', '2018-01-24', 25, 'Paid'),
(1007, 'C006', '2020-01-24', 'Sea', '2030-01-24', 15, 'Pending'),
(1008, 'C002', '2022-01-24', 'Air', '2023-01-24', 20, 'Paid'),
(1009, 'C007', '2024-01-24', 'Ground', '2028-01-24', 10, 'Paid'),
(1010, 'C008', '2026-01-24', 'Sea', '2010-02-24', 12, 'Pending'),
(1011, 'C001', '2001-02-24', 'Air', '2002-02-24', 20, 'Paid'),
(1012, 'C009', '2003-02-24', 'Ground', '2006-02-24', 10, 'Pending'),
(1013, 'C010', '2005-02-24', 'Air', '2006-02-24', 25, 'Paid'),
(1014, 'C002', '2008-02-24', 'Ground', '2012-02-24', 10, 'Pending'),
(1015, 'C011', '2009-02-24', 'Sea', '2012-02-24', 15, 'Paid'),
(1016, 'C012', '2012-02-24', 'Ground', '2015-02-24', 10, 'Paid'),
(1017, 'C007', '2016-02-24', 'Air', '2016-02-24', 20, 'Pending'),
(1018, 'C001', '2018-02-24', 'Sea', '2025-02-24', 15, 'Pending'),
(1019, 'C006', '2020-02-24', 'Ground', '2020-02-24', 10, 'Paid'),
(1020, 'C009', '2022-02-24', 'Air', '2023-02-24', 25, 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `Product`
--

CREATE TABLE `Product` (
  `ProductID` char(5) NOT NULL,
  `ProductName` varchar(50) NOT NULL,
  `UnitPrice` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Product`
--

INSERT INTO `Product` (`ProductID`, `ProductName`, `UnitPrice`) VALUES
('P101', 'Wireless Mouse', 15),
('P102', 'Keyboard', 45),
('P103', 'External Hard Drive', 80),
('P104', 'HDMI Cable', 10),
('P105', 'Laptop Stand', 30),
('P106', 'USB Hub', 25),
('P107', 'Bluetooth Speaker', 50),
('P108', 'Portable Charger', 20),
('P109', 'Noise-Cancelling Headphones', 120),
('P110', 'Laptop Bag', 40),
('P111', 'Smartphone Case', 15),
('P112', 'Wireless Keyboard', 50),
('P113', 'Monitor Stand', 35),
('P114', 'Gaming Mouse', 40);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Customer`
--
ALTER TABLE `Customer`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `OrderDetails`
--
ALTER TABLE `OrderDetails`
  ADD KEY `OrderID` (`OrderID`),
  ADD KEY `ProductID` (`ProductID`);

--
-- Indexes for table `Orders`
--
ALTER TABLE `Orders`
  ADD PRIMARY KEY (`OrderID`),
  ADD KEY `CustomerID` (`CustomerID`);

--
-- Indexes for table `Product`
--
ALTER TABLE `Product`
  ADD PRIMARY KEY (`ProductID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `OrderDetails`
--
ALTER TABLE `OrderDetails`
  ADD CONSTRAINT `orderdetails_ibfk_1` FOREIGN KEY (`OrderID`) REFERENCES `Orders` (`OrderID`),
  ADD CONSTRAINT `orderdetails_ibfk_2` FOREIGN KEY (`ProductID`) REFERENCES `Product` (`ProductID`);

--
-- Constraints for table `Orders`
--
ALTER TABLE `Orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CustomerID`) REFERENCES `Customer` (`CustomerID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
