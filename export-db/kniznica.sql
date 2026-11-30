/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: kniznica
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `knihy`
--

DROP TABLE IF EXISTS `knihy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `knihy` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `NAZOV` varchar(150) NOT NULL,
  `AUTOR` varchar(120) NOT NULL,
  `ROK` int(11) NOT NULL,
  `cena` decimal(5,2) DEFAULT NULL,
  `pocet_kusov` int(11) NOT NULL DEFAULT 3,
  `kategoria` varchar(50) NOT NULL DEFAULT 'Beletria',
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knihy`
--

LOCK TABLES `knihy` WRITE;
/*!40000 ALTER TABLE `knihy` DISABLE KEYS */;
INSERT INTO `knihy` VALUES
(1,'Hobit','Tolkien',1937,8.20,4,'Fantasy'),
(2,'1984','Orwell',1949,9.90,2,'Sci-Fi'),
(3,'Duna','Herbert',1965,18.00,2,'Sci-Fi');
/*!40000 ALTER TABLE `knihy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pouzivatelia`
--

DROP TABLE IF EXISTS `pouzivatelia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pouzivatelia` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `meno` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `heslo_hash` varchar(255) NOT NULL,
  `vytvoreny` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pouzivatelia`
--

LOCK TABLES `pouzivatelia` WRITE;
/*!40000 ALTER TABLE `pouzivatelia` DISABLE KEYS */;
INSERT INTO `pouzivatelia` VALUES
(10,'Antybura  Anastasiia','antyb06@gmail.com','$2b$10$R8UzDwc.qyAzzNqLtFa1Yei4H45wKETLpv0zQKtBmt4xeqPXKbYUG','2026-11-23 10:18:28'),
(11,'Pomarenko Ihor','xponomarenko@stuba.sk','$2b$10$OH.HJSI4wBBqJv7yG7Glv.fkVvRen/fj0dKhL1zf.2h1Qf/eatvWW','2026-11-23 10:19:11'),
(12,'Frants Robert','xfrants@stuba.sk','$2b$10$vvWxp/qL9fAUFO0VQXu5u.Pct3aJCVek6XXZX4BLRAfEt.aSwSdwm','2026-11-23 10:19:53'),
(13,'Maksym Susik','xsusik@stuba.sk','$2b$10$.QSIe6bmLNkb6aOq.Hrgh.QKrukFefR3wY0WykL9IgxFomNGqEcDW','2026-11-23 10:21:33'),
(14,'Petrovskyi Yevhenii','xpetrovskyi@stuba.sk','$2b$10$uogn5mC0Li/rRKAS5lxqtuAHEXbRgCz7qdFSkv3hT4ldAo8q455iS','2026-11-23 10:23:05'),
(15,'Pavlenko Yurii','xpavlenko@stuba.sk','$2b$10$bYae9X6EKK9MVy5WIQhzMuFcR4D.9JeqsOyFhxChz7M7v0zTnGdUC','2026-11-23 10:24:11'),
(17,'Maksym SusIK','xsusik2@stuba.sk','$2b$10$RRY7rDWssNpWsOPWJdfuGuH0bpQjT4Aw3//F6gUg1hK7d5fawEsa.','2026-11-30 09:51:21');
/*!40000 ALTER TABLE `pouzivatelia` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vypozicky`
--

DROP TABLE IF EXISTS `vypozicky`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `vypozicky` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pouzivatel_id` int(11) NOT NULL,
  `kniha_id` int(11) NOT NULL,
  `datum_vypozicky` date NOT NULL,
  `vratena` tinyint(1) NOT NULL DEFAULT 0,
  `poznamka` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vypozicky`
--

LOCK TABLES `vypozicky` WRITE;
/*!40000 ALTER TABLE `vypozicky` DISABLE KEYS */;
INSERT INTO `vypozicky` VALUES
(1,13,1,'2026-11-10',0,'Predlzena vypozicka'),
(2,13,2,'2026-11-15',1,NULL),
(3,13,3,'2026-11-22',0,'Poskodeny obal');
/*!40000 ALTER TABLE `vypozicky` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 12:04:17
