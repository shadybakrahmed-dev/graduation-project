-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: graduation_project
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `report_id` int DEFAULT NULL,
  `rating` tinyint NOT NULL,
  `comment` text,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`feedback_id`),
  KEY `fk_feedback_user` (`user_id`),
  KEY `fk_feedback_report` (`report_id`),
  CONSTRAINT `fk_feedback_report` FOREIGN KEY (`report_id`) REFERENCES `reports` (`report_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_feedback_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_rating` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,1,1,5,'Very helpful','2026-11-30 16:40:52'),(2,2,NULL,4,'Nice app','2026-11-30 16:40:52'),(3,1,1,5,'Very helpful','2026-11-30 16:47:19'),(4,2,NULL,4,'Nice app','2026-11-30 16:47:19');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `report_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `scan_id` int NOT NULL,
  `title` varchar(150) NOT NULL,
  `summary` text,
  `generated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`report_id`),
  KEY `fk_report_user` (`user_id`),
  KEY `fk_report_scan` (`scan_id`),
  CONSTRAINT `fk_report_scan` FOREIGN KEY (`scan_id`) REFERENCES `scan_history` (`scan_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_report_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES (1,1,1,'Energy drink report','Low risk item','2026-11-30 16:40:52'),(2,1,2,'Message report','High risk phishing message','2026-11-30 16:40:52'),(3,1,1,'Energy drink report','Low risk item','2026-11-30 16:47:19'),(4,1,2,'Message report','High risk phishing message','2026-11-30 16:47:19');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `risk_indicators`
--

DROP TABLE IF EXISTS `risk_indicators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `risk_indicators` (
  `indicator_id` int NOT NULL AUTO_INCREMENT,
  `result_id` int NOT NULL,
  `indicator_name` varchar(100) NOT NULL,
  `description` text,
  `severity` enum('low','medium','high') NOT NULL DEFAULT 'low',
  PRIMARY KEY (`indicator_id`),
  KEY `fk_indicator_result` (`result_id`),
  CONSTRAINT `fk_indicator_result` FOREIGN KEY (`result_id`) REFERENCES `risk_results` (`result_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `risk_indicators`
--

LOCK TABLES `risk_indicators` WRITE;
/*!40000 ALTER TABLE `risk_indicators` DISABLE KEYS */;
INSERT INTO `risk_indicators` VALUES (1,2,'Phishing words','Message uses prize bait','high'),(2,3,'No HTTPS','Website is not secure','medium'),(3,2,'Phishing words','Message uses prize bait','high'),(4,3,'No HTTPS','Website is not secure','medium');
/*!40000 ALTER TABLE `risk_indicators` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `risk_results`
--

DROP TABLE IF EXISTS `risk_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `risk_results` (
  `result_id` int NOT NULL AUTO_INCREMENT,
  `item_id` int NOT NULL,
  `risk_level` enum('low','medium','high') NOT NULL,
  `risk_score` decimal(5,2) NOT NULL,
  `analyzed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`result_id`),
  KEY `fk_result_item` (`item_id`),
  CONSTRAINT `fk_result_item` FOREIGN KEY (`item_id`) REFERENCES `scanned_items` (`item_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `risk_results`
--

LOCK TABLES `risk_results` WRITE;
/*!40000 ALTER TABLE `risk_results` DISABLE KEYS */;
INSERT INTO `risk_results` VALUES (1,1,'low',20.50,'2026-11-30 16:40:52'),(2,2,'high',88.00,'2026-11-30 16:40:52'),(3,3,'medium',55.75,'2026-11-30 16:40:52');
/*!40000 ALTER TABLE `risk_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scan_history`
--

DROP TABLE IF EXISTS `scan_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scan_history` (
  `scan_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `scan_type` enum('image','text','url') NOT NULL DEFAULT 'image',
  `scanned_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('pending','completed','failed') NOT NULL DEFAULT 'pending',
  PRIMARY KEY (`scan_id`),
  KEY `fk_scan_user` (`user_id`),
  CONSTRAINT `fk_scan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scan_history`
--

LOCK TABLES `scan_history` WRITE;
/*!40000 ALTER TABLE `scan_history` DISABLE KEYS */;
INSERT INTO `scan_history` VALUES (1,1,'image','2026-11-30 16:39:13','completed'),(2,1,'text','2026-11-30 16:39:13','completed'),(3,2,'url','2026-11-30 16:39:13','pending');
/*!40000 ALTER TABLE `scan_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scanned_items`
--

DROP TABLE IF EXISTS `scanned_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `scanned_items` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `scan_id` int NOT NULL,
  `item_name` varchar(150) NOT NULL,
  `item_content` text,
  `category` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `fk_item_scan` (`scan_id`),
  CONSTRAINT `fk_item_scan` FOREIGN KEY (`scan_id`) REFERENCES `scan_history` (`scan_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scanned_items`
--

LOCK TABLES `scanned_items` WRITE;
/*!40000 ALTER TABLE `scanned_items` DISABLE KEYS */;
INSERT INTO `scanned_items` VALUES (1,1,'Energy Drink','Contains caffeine and sugar','food'),(2,2,'Suspicious Message','Click here to win a prize','text'),(3,3,'Unknown Website','http://free-gift.example','url'),(4,1,'Energy Drink','Contains caffeine and sugar','food'),(5,2,'Suspicious Message','Click here to win a prize','text'),(6,3,'Unknown Website','http://free-gift.example','url');
/*!40000 ALTER TABLE `scanned_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('user','admin') NOT NULL DEFAULT 'user',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Ahmed Ali','ahmed@example.com','hash_123','01011111111','user','2026-11-30 16:37:24'),(2,'Sara Mohamed','sara@example.com','hash_456','01022222222','user','2026-11-30 16:37:24'),(3,'Admin Shady','admin@example.com','hash_789','01099999999','admin','2026-11-30 16:37:24');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-04  0:24:26
