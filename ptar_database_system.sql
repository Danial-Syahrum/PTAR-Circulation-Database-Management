-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 07, 2026 at 04:40 PM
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
-- Database: `ptar database system`
--

-- --------------------------------------------------------

--
-- Table structure for table `author`
--

CREATE TABLE `author` (
  `AUTHOR_ID` int(11) NOT NULL,
  `AUTHOR_NAME` varchar(45) DEFAULT NULL,
  `NATIONALITY` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `author`
--

INSERT INTO `author` (`AUTHOR_ID`, `AUTHOR_NAME`, `NATIONALITY`) VALUES
(1, 'J.K. Rowling', 'British'),
(2, 'George Orwell', 'British'),
(3, 'Haruki Murakami', 'Japanese'),
(4, 'Agatha Christie', 'British'),
(5, 'Stephen King', 'American'),
(6, 'Chimamanda Ngozi Adichie', 'Nigerian'),
(7, 'Yuval Noah Harari', 'Israeli');

-- --------------------------------------------------------

--
-- Table structure for table `book`
--

CREATE TABLE `book` (
  `BOOK_ID` int(11) NOT NULL,
  `TITLE` varchar(255) DEFAULT NULL,
  `PUBLISHER` varchar(100) DEFAULT NULL,
  `YEAR_PUBLISH` year(4) DEFAULT NULL,
  `CATEGORY_CATEGORY_ID` int(11) DEFAULT NULL,
  `STATUS` varchar(45) DEFAULT NULL,
  `AUTHOR_AUTHOR_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book`
--

INSERT INTO `book` (`BOOK_ID`, `TITLE`, `PUBLISHER`, `YEAR_PUBLISH`, `CATEGORY_CATEGORY_ID`, `STATUS`, `AUTHOR_AUTHOR_ID`) VALUES
(101, 'Harry Potter and the Sorcerers Stone', 'Bloomsbury', '1997', 1, 'Available', 1),
(102, '1984', 'Secker & Warburg', '1949', 2, 'Available', 2),
(103, 'Norwegian Wood', 'Kodansha', '1987', 6, 'Borrowed', 3),
(104, 'Murder on the Orient Express', 'Collins Crime Club', '1934', 3, 'Available', 4),
(105, 'The Shining', 'Doubleday', '1977', 5, 'Available', 5),
(106, 'Americanah', 'Alfred A. Knopf', '2013', 6, 'Borrowed', 6),
(107, 'Sapiens: A Brief History of Humankind', 'Harper', '2011', 7, 'Available', 7),
(108, 'Animal Farm', 'Secker & Warburg', '1945', 2, 'Available', 2),
(109, 'The Murder of Roger Ackroyd', 'Collins Crime Club', '1926', 3, 'Available', 4),
(110, 'Kafka on the Shore', 'Shinchosha', '2002', 1, 'Available', 3);

-- --------------------------------------------------------

--
-- Table structure for table `borrowing`
--

CREATE TABLE `borrowing` (
  `BORROWING_ID` varchar(45) NOT NULL,
  `RETURN_DATE` int(11) DEFAULT NULL,
  `DUE_DATE` varchar(45) DEFAULT NULL,
  `BORROW_DATE` varchar(45) DEFAULT NULL,
  `FINE_AMOUNT` varchar(45) DEFAULT NULL,
  `MEM_ID` int(11) DEFAULT NULL,
  `BOOK_ID` int(11) DEFAULT NULL,
  `STAFF_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `borrowing`
--

INSERT INTO `borrowing` (`BORROWING_ID`, `RETURN_DATE`, `DUE_DATE`, `BORROW_DATE`, `FINE_AMOUNT`, `MEM_ID`, `BOOK_ID`, `STAFF_ID`) VALUES
('BR001', 0, '2024-12-25', '2024-12-11', '0.00', 1001, 103, 2001),
('BR002', 1, '2024-12-05', '2024-11-25', '5.00', 1002, 106, 2002),
('BR003', 0, '2024-12-28', '2024-12-14', '0.00', 1004, 101, 2003),
('BR004', 0, '2024-12-30', '2024-12-16', '0.00', 1005, 107, 2001),
('BR005', 1, '2024-11-28', '2024-11-14', '0.00', 1006, 104, 2002),
('BR006', 0, '2025-01-15', '2024-12-29', '0.00', 1007, 110, 2004);

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `CATEGORY_ID` int(11) NOT NULL,
  `CATEGORY_NAME` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`CATEGORY_ID`, `CATEGORY_NAME`) VALUES
(1, 'Fantasy'),
(2, 'Science Fiction'),
(3, 'Mystery'),
(4, 'Romance'),
(5, 'Horror'),
(6, 'Historical Fiction'),
(7, 'Non-Fiction'),
(8, 'Biography');

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `MEM_ID` int(11) NOT NULL,
  `EMAIL` varchar(45) DEFAULT NULL,
  `PHONE` varchar(45) DEFAULT NULL,
  `STATUS` varchar(45) DEFAULT NULL,
  `MEMBER_NAME` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`MEM_ID`, `EMAIL`, `PHONE`, `STATUS`, `MEMBER_NAME`) VALUES
(1001, 'alice.johnson@email.com', '012-3456789', 'Active', 'Alice Johnson'),
(1002, 'bob.smith@email.com', '013-4567890', 'Active', 'Bob Smith'),
(1003, 'charlie.brown@email.com', '014-5678901', 'Suspended', 'Charlie Brown'),
(1004, 'diana.prince@email.com', '015-6789012', 'Active', 'Diana Prince'),
(1005, 'edward.wong@email.com', '016-7890123', 'Active', 'Edward Wong'),
(1006, 'fiona.green@email.com', '017-8901234', 'Active', 'Fiona Green'),
(1007, 'george.harris@email.com', '018-9012345', 'Active', 'George Harris');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `STAFF_ID` int(11) NOT NULL,
  `STAFF_NAME` varchar(45) DEFAULT NULL,
  `POSITION` varchar(45) DEFAULT NULL,
  `PASSWORD` varchar(45) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`STAFF_ID`, `STAFF_NAME`, `POSITION`, `PASSWORD`) VALUES
(2001, 'John Davis', 'Librarian', 'lib@2024'),
(2002, 'Sarah Miller', 'Assistant Librarian', 'assist@2024'),
(2003, 'Michael Chen', 'Clerk', 'clerk@2024'),
(2004, 'Lisa Taylor', 'Manager', 'mgr@2024'),
(2005, 'David Wilson', 'Supervisor', 'super@2024');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `author`
--
ALTER TABLE `author`
  ADD PRIMARY KEY (`AUTHOR_ID`);

--
-- Indexes for table `book`
--
ALTER TABLE `book`
  ADD PRIMARY KEY (`BOOK_ID`),
  ADD KEY `CATEGORY_CATEGORY_ID` (`CATEGORY_CATEGORY_ID`),
  ADD KEY `AUTHOR_AUTHOR_ID` (`AUTHOR_AUTHOR_ID`);

--
-- Indexes for table `borrowing`
--
ALTER TABLE `borrowing`
  ADD PRIMARY KEY (`BORROWING_ID`),
  ADD KEY `MEM_ID` (`MEM_ID`),
  ADD KEY `BOOK_ID` (`BOOK_ID`),
  ADD KEY `STAFF_ID` (`STAFF_ID`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`CATEGORY_ID`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`MEM_ID`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`STAFF_ID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `book`
--
ALTER TABLE `book`
  ADD CONSTRAINT `book_ibfk_1` FOREIGN KEY (`CATEGORY_CATEGORY_ID`) REFERENCES `category` (`CATEGORY_ID`),
  ADD CONSTRAINT `book_ibfk_2` FOREIGN KEY (`AUTHOR_AUTHOR_ID`) REFERENCES `author` (`AUTHOR_ID`);

--
-- Constraints for table `borrowing`
--
ALTER TABLE `borrowing`
  ADD CONSTRAINT `borrowing_ibfk_1` FOREIGN KEY (`MEM_ID`) REFERENCES `members` (`MEM_ID`),
  ADD CONSTRAINT `borrowing_ibfk_2` FOREIGN KEY (`BOOK_ID`) REFERENCES `book` (`BOOK_ID`),
  ADD CONSTRAINT `borrowing_ibfk_3` FOREIGN KEY (`STAFF_ID`) REFERENCES `staff` (`STAFF_ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
