-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: eauction_db
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) DEFAULT '0',
  `user_type_id` int DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `reset_token` varchar(255) DEFAULT NULL,
  `reset_token_expiry` datetime(6) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `user_type_id` (`user_type_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`user_type_id`) REFERENCES `user_types` (`user_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'admin@test.com','$2a$10$SqyKwdtt0guhYUv75ZpWuOIKDy95Uar1BJbVgTWg7KZz2NLeDiAzC','Admin','User',NULL,1,0,1,'2026-03-18 12:58:08','2026-03-18 10:44:27',NULL,NULL,NULL,NULL),(2,'gracy@gmail.com','$2a$10$8mciYHi2QfvkEWgGodLf4.Ii1TQiV45MM.kZId/Ei5A/hUwb8k8bW','Gracy','Patel',NULL,1,0,2,'2026-03-18 07:38:05','2026-03-18 07:38:18',NULL,'1e94a38e-0e90-4896-822b-82475d129229','2026-04-19 07:56:48.146428',NULL),(3,'gracypatel2446@gmail.com','$2a$10$Pspq.DLqgFpywKdpPVpUS.WsNIP6w./zkwzebwk.SYFamDX4yPy2i','Gracy','Patel',NULL,1,0,2,'2026-03-18 09:55:53','2026-03-18 10:09:49',NULL,NULL,NULL,NULL),(4,'gr@gmail.com','$2a$10$JxFkdKZJAgip3499yc/kO.bZZlaP0gXCRKubYPHZ/nzy8iFV5LHUS','Gracy','Patel',NULL,1,0,3,'2026-03-18 09:56:47','2026-03-18 10:10:54',NULL,NULL,NULL,NULL),(6,'gracypatel@gmail.com','$2a$10$Pne3m4T/M47E4PfRk0ho5ecOwS4g08Me7lrCtUvS76aVW65hmA8Yq','Gracy','Patel',NULL,1,0,1,'2026-03-18 11:23:00','2026-03-18 11:23:00',NULL,NULL,NULL,NULL),(7,'gra@gmail.com','$2a$10$P2R5x8.CdLr7HBjkg63k4OH6URm4IP9d4qnC5IuPOsrkKGyYvdDI6','Gracy','Patel',NULL,1,0,3,'2026-03-18 11:23:54','2026-03-18 11:23:54',NULL,NULL,NULL,NULL),(8,'swapnil@gmail.com','$2a$10$iWOYo75NL/DrMNXKkxJ3N.4Ql3XZ7zXsKGP1i7h9eYXeSlCn0NUuG','Swapnil','Patel',NULL,1,0,2,'2026-04-18 04:42:25','2026-04-18 04:42:25',NULL,NULL,NULL,NULL),(9,'gracypatel1@gmail.com','$2a$10$wiqunr2RRrCDdbKuLAxcDeQo9vnaSwKB0MbLnWCTAAK3IW9kl6hIC','Gracy','Patel',NULL,1,0,2,'2026-04-18 04:42:54','2026-04-18 04:42:54',NULL,NULL,NULL,NULL);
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

-- Dump completed on 2026-04-18 14:57:36
