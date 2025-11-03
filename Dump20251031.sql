CREATE DATABASE  IF NOT EXISTS `traveler_trip` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `traveler_trip`;
-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (x86_64)
--
-- Host: 127.0.0.1    Database: traveler_trip
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `accommodation`
--

DROP TABLE IF EXISTS `accommodation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accommodation` (
  `accommodation_type_id` int NOT NULL,
  `accommodation_type_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`accommodation_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accommodation`
--

LOCK TABLES `accommodation` WRITE;
/*!40000 ALTER TABLE `accommodation` DISABLE KEYS */;
INSERT INTO `accommodation` VALUES (1,'Hotel'),(2,'Resort'),(3,'Villa'),(4,'Airbnb'),(5,'Hostel'),(6,'Riad'),(7,'Vacation rental'),(8,''),(9,'Guesthouse');
/*!40000 ALTER TABLE `accommodation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `destination`
--

DROP TABLE IF EXISTS `destination`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `destination` (
  `destination_id` int NOT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`destination_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `destination`
--

LOCK TABLES `destination` WRITE;
/*!40000 ALTER TABLE `destination` DISABLE KEYS */;
INSERT INTO `destination` VALUES (1,'London','United Kingdom'),(2,'Phuket','Thailand'),(3,'Bali','Indonesia'),(4,'New York','United States'),(5,'Tokyo','Japan'),(6,'Paris','France'),(7,'Sydney','Australia'),(8,'Rio de Janeiro','Brazil'),(9,'Amsterdam','Netherlands'),(10,'Dubai','United Arab Emirates'),(11,'Cancun','Mexico'),(12,'Barcelona','Spain'),(13,'Honolulu','Hawaii'),(14,'Berlin','Germany'),(15,'Marrakech','Morocco'),(16,'Edinburgh','Scotland'),(17,'Bangkok','Thailand'),(18,'Vancouver','Canada'),(19,'Seoul','South Korea'),(20,'Los Angeles','United States'),(21,'Rome','Italy'),(22,'Cape Town','South Africa'),(23,'Santorini','Italy'),(24,'Phnom Penh','Cambodge'),(25,'Athens','Greece'),(26,'Auckland','New Zealand');
/*!40000 ALTER TABLE `destination` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transportation`
--

DROP TABLE IF EXISTS `transportation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transportation` (
  `transportation_type_id` int NOT NULL,
  `transportation_type_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`transportation_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transportation`
--

LOCK TABLES `transportation` WRITE;
/*!40000 ALTER TABLE `transportation` DISABLE KEYS */;
INSERT INTO `transportation` VALUES (1,'Flight'),(2,'Train'),(3,'Plane'),(4,'Bus'),(5,'Car rental'),(6,'Subway'),(7,''),(8,'Car'),(9,'Ferry'),(10,'Airplane');
/*!40000 ALTER TABLE `transportation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `traveler`
--

DROP TABLE IF EXISTS `traveler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `traveler` (
  `traveler_id` int NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(50) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`traveler_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `traveler`
--

LOCK TABLES `traveler` WRITE;
/*!40000 ALTER TABLE `traveler` DISABLE KEYS */;
INSERT INTO `traveler` VALUES (1,'John','Smith',35,'Male','American'),(2,'Jane','Doe',28,'Female','Canadian'),(3,'David','Lee',45,'Male','Korean'),(4,'Sarah','Johnson',29,'Female','British'),(5,'Kim','Nguyen',26,'Female','Vietnamese'),(6,'Michael','Brown',42,'Male','American'),(7,'Emily','Davis',33,'Female','Australian'),(8,'Lucas','Santos',25,'Male','Brazilian'),(9,'Laura','Janssen',31,'Female','Dutch'),(10,'Mohammed','Ali',39,'Male','Emirati'),(11,'Ana','Hernandez',27,'Female','Mexican'),(12,'Carlos','Garcia',36,'Male','Spanish'),(13,'Lily','Wong',29,'Female','Chinese'),(14,'Hans','Mueller',48,'Male','German'),(15,'Fatima','Khouri',26,'Female','Moroccan'),(16,'James','MacKenzie',32,'Male','Scottish'),(17,'Michael','Chang',28,'Male','Chinese'),(18,'Olivia','Rodriguez',35,'Female','British'),(19,'Kenji','Nakamura',45,'Male','Japanese'),(20,'Emily','Lee',27,'Female','American'),(21,'James','Wilson',32,'Male','Australian'),(22,'Sofia','Russo',29,'Female','Italian'),(23,'Raj','Patel',40,'Male','Indian'),(24,'Lily','Nguyen',24,'Female','Vietnamese'),(25,'David','Kim',34,'Male','Korean'),(26,'Maria','Garcia',31,'Female','Spanish'),(27,'Alice','Smith',30,'Female','American'),(28,'Bob','Johnson',45,'Male','Canadian'),(29,'Charlie','Lee',25,'Male','Korean'),(30,'Emma','Davis',28,'Female','British'),(31,'Olivia','Martin',33,'Female','Australian'),(32,'Harry','Wilson',20,'Male','American'),(33,'Sophia','Lee',37,'Female','Canadian'),(34,'James','Brown',42,'Male','British'),(35,'Mia','Johnson',31,'Female','American'),(36,'William','Davis',27,'Male','Korean'),(37,'Amelia','Brown',38,'Female','Australian'),(38,'Adam','Lee',33,'Male','Canadian'),(39,'Sarah','Wong',28,'Female','Chinese'),(40,'Maria','Silva',30,'Female','Brazilian'),(41,'Peter','Brown',55,'Male','British'),(42,'Emma','Garcia',27,'Female','Spanish'),(43,'Michael','Davis',41,'Male','American'),(44,'Nina','Patel',29,'Female','Indian'),(45,'Kevin','Kim',24,'Male','Korean'),(46,'Laura','van den Berg',31,'Female','Dutch'),(47,'Jennifer','Nguyen',31,'Female','Canadian'),(48,'Rachel','Lee',27,'Female','South Korean'),(49,'Jessica','Wong',28,'Female','Canadian'),(50,'Felipe','Almeida',30,'Male','Brazilian'),(51,'Nisa','Patel',23,'Female','Indian'),(52,'Ben','Smith',35,'Male','British'),(53,'Laura','Gomez',29,'Female','Spanish'),(54,'Park','Min Woo',27,'Male','South Korean'),(55,'Michael','Chen',26,'Male','Chinese'),(56,'Sofia','Rossi',33,'Female','Italian'),(57,'Rachel','Sanders',35,'Female','American'),(58,'Emily','Watson',29,'Female','British'),(59,'Ana','Rodriguez',31,'Female','Spanish'),(60,'Tom','Wilson',27,'Male','American'),(61,'Olivia','Green',39,'Female','French'),(62,'James','Chen',25,'Male','American'),(63,'Lila','Patel',33,'Female','Indian'),(64,'Marco','Rossi',41,'Male','Italian'),(65,'Sarah','Brown',37,'Female','British'),(66,'Sarah','Lee',35,'Female','South Korean'),(67,'Alex','Kim',29,'Male','American'),(68,'Maria','Hernandez',42,'Female','Mexican'),(69,'Mark','Johnson',31,'Male','South African'),(70,'Amanda','Chen',25,'Female','Taiwanese'),(71,'Nana','Kwon',27,'Female','Korean'),(72,'Tom','Hanks',60,'Male','American'),(73,'Emma','Watson',32,'Female','British'),(74,'James','Kim',41,'Male','American'),(75,'Fatima','Ahmed',24,'Female','Emirati'),(76,'Liam','Nguyen',26,'Male','Vietnamese'),(77,'Giulia','Rossi',30,'Female','Italian'),(78,'Putra','Wijaya',33,'Male','Indonesian'),(79,'Kim','Min-ji',27,'Female','Korean'),(80,'Emily','Johnson',28,'Female','Canada'),(81,'Michael','Wong',50,'Male','China'),(82,'Jessica','Chen',31,'Female','Taiwan'),(83,'Ken','Tanaka',42,'Male','Japan'),(84,'Rodrigo','Oliveira',33,'Male','Brazil'),(85,'Olivia','Kim',29,'Female','South Korea'),(86,'Robert','Mueller',41,'Male','Germany'),(87,'Lisa','Chen',30,'Female','Taiwan'),(88,'Emily','Wong',38,'Female','United Kingdom'),(89,'Mark','Tan',45,'Male','Singapore'),(90,'Emma','Lee',31,'Female','Italy'),(91,'George','Chen',27,'Male','Greece'),(92,'Sophia','Kim',29,'Female','United Arab Emirates'),(93,'Alex','Ng',33,'Male','Cambodia'),(94,'Cindy','Chen',26,'Female','Chinese'),(95,'Emily','Kim',29,'Female','Korean'),(96,'Frank','Li',41,'Male','American'),(97,'Gina','Lee',35,'Female','Korean'),(98,'Henry','Kim',24,'Male','Korean'),(99,'Isabella','Chen',30,'Female','Chinese'),(100,'Jack','Smith',28,'Male','American'),(101,'Katie','Johnson',33,'Female','Canadian'),(102,'John','Doe',35,'Male','American'),(103,'Jane','Smith',28,'Female','British'),(104,'Michael','Johnson',45,'Male','South African'),(105,'Jose','Perez',37,'Male','Brazilian'),(106,'Emma','Wilson',29,'Female','Canadian'),(107,'Ryan','Chen',34,'Male','Chinese'),(108,'Sofia','Rodriguez',25,'Female','Spanish'),(109,'William','Brown',39,'Male','New Zealander');
/*!40000 ALTER TABLE `traveler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trip`
--

DROP TABLE IF EXISTS `trip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trip` (
  `trip_id` int NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `duration` int DEFAULT NULL,
  `accommodation_cost` int DEFAULT NULL,
  `transportation_cost` int DEFAULT NULL,
  `destination_id` int DEFAULT NULL,
  `traveler_id` int DEFAULT NULL,
  `transportation_type_id` int DEFAULT NULL,
  `accommodation_type_id` int DEFAULT NULL,
  PRIMARY KEY (`trip_id`),
  KEY `destination_id` (`destination_id`),
  KEY `traveler_id` (`traveler_id`),
  KEY `transportation_type_id` (`transportation_type_id`),
  KEY `accommodation_type_id` (`accommodation_type_id`),
  CONSTRAINT `trip_ibfk_1` FOREIGN KEY (`destination_id`) REFERENCES `destination` (`destination_id`),
  CONSTRAINT `trip_ibfk_2` FOREIGN KEY (`traveler_id`) REFERENCES `traveler` (`traveler_id`),
  CONSTRAINT `trip_ibfk_3` FOREIGN KEY (`transportation_type_id`) REFERENCES `transportation` (`transportation_type_id`),
  CONSTRAINT `trip_ibfk_4` FOREIGN KEY (`accommodation_type_id`) REFERENCES `accommodation` (`accommodation_type_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trip`
--

LOCK TABLES `trip` WRITE;
/*!40000 ALTER TABLE `trip` DISABLE KEYS */;
INSERT INTO `trip` VALUES (1,'2023-05-01','2023-05-08',7,1200,600,1,1,1,1),(2,'2023-06-15','2023-06-20',5,800,500,2,2,1,2),(3,'2023-07-01','2023-07-08',7,1000,700,3,3,1,3),(4,'2023-08-15','2023-08-29',14,2000,1000,4,4,1,1),(5,'2023-09-10','2023-09-17',7,700,200,5,5,2,4),(6,'2023-10-05','2023-10-10',5,1500,800,6,6,1,1),(7,'2023-11-20','2023-11-30',10,500,1200,7,7,1,5),(8,'2024-01-05','2024-01-12',7,900,600,8,8,1,4),(9,'2024-02-14','2024-02-21',7,1200,200,9,9,2,1),(10,'2024-03-10','2024-03-17',7,2500,800,10,10,1,2),(11,'2024-04-01','2024-04-08',7,1000,500,11,11,1,1),(12,'2024-05-15','2024-05-22',7,800,100,12,12,2,4),(13,'2024-06-10','2024-06-18',8,3000,1200,13,13,1,2),(14,'2024-07-01','2024-07-10',9,1400,700,14,14,1,1),(15,'2024-08-20','2024-08-27',7,600,400,15,15,1,6),(16,'2024-09-05','2024-09-12',7,900,150,16,16,2,1),(17,'2023-09-01','2023-09-10',9,0,0,6,4,3,1),(18,'2023-08-15','2023-08-25',10,0,0,3,17,3,2),(19,'2023-07-22','2023-07-28',6,0,0,1,18,2,1),(20,'2023-10-05','2023-10-15',10,0,0,5,19,3,1),(21,'2023-11-20','2023-11-25',5,0,0,4,20,4,4),(22,'2023-12-05','2023-12-12',7,0,0,7,21,3,1),(23,'2023-11-01','2023-11-08',7,0,0,21,22,2,4),(24,'2023-09-15','2023-09-23',8,0,0,17,23,3,5),(25,'2023-12-22','2023-12-28',6,0,0,6,24,2,1),(26,'2023-08-01','2023-08-10',9,0,0,NULL,25,3,2),(27,'2023-10-20','2023-10-28',8,0,0,12,26,2,1),(28,'2022-05-10','2022-05-18',8,0,0,NULL,27,3,1),(29,'2022-06-15','2022-06-22',7,0,0,NULL,28,2,5),(30,'2022-07-02','2022-07-11',9,0,0,NULL,29,5,4),(31,'2022-08-20','2022-09-02',13,0,0,NULL,30,5,1),(32,'2022-09-05','2022-09-14',9,0,0,NULL,31,4,5),(33,'2022-10-12','2022-10-20',8,0,0,NULL,32,3,4),(34,'2022-11-08','2022-11-15',7,0,0,NULL,33,2,1),(35,'2023-01-05','2023-01-15',10,0,0,NULL,34,3,4),(36,'2023-02-14','2023-02-20',6,0,0,NULL,35,2,5),(37,'2023-03-23','2023-03-31',8,0,0,NULL,36,5,1),(38,'2023-04-19','2023-04-26',7,0,0,NULL,37,4,4),(39,'2022-06-12','2022-06-19',7,1400,600,6,35,3,1),(40,'2023-01-02','2023-01-09',7,800,150,7,38,2,4),(41,'2022-12-10','2022-12-18',8,500,900,5,39,3,5),(42,'2023-07-01','2023-07-08',7,2200,800,11,1,3,2),(43,'2022-11-20','2022-11-27',7,1200,700,8,40,3,1),(44,'2023-03-05','2023-03-12',7,900,100,1,41,2,4),(45,'2023-08-18','2023-08-25',7,600,600,12,42,3,5),(46,'2022-09-15','2022-09-22',7,1500,500,NULL,43,3,1),(47,'2023-05-01','2023-05-07',6,500,50,17,44,4,4),(48,'2022-07-10','2022-07-17',7,400,150,18,45,2,5),(49,'2023-06-20','2023-06-28',8,1100,700,9,46,3,1),(50,'2023-08-15','2023-08-22',7,0,0,6,47,2,1),(51,'2023-10-10','2023-10-20',10,0,0,5,25,4,5),(52,'2023-11-05','2023-11-12',7,0,0,7,48,5,4),(53,'2023-12-24','2023-12-31',7,0,0,4,49,1,1),(54,'2024-01-15','2024-01-24',9,0,0,8,50,2,4),(55,'2024-02-01','2024-02-09',8,0,0,17,51,4,5),(56,'2024-03-15','2024-03-23',8,0,0,1,52,2,1),(57,'2024-04-05','2024-04-13',8,0,0,12,53,5,4),(58,'2024-05-10','2024-05-18',8,0,0,19,54,6,5),(59,'2024-06-20','2024-06-27',7,0,0,20,55,5,1),(60,'2024-07-15','2024-07-23',8,0,0,21,56,2,4),(61,'2022-07-12','2022-07-18',6,1200,800,6,57,3,1),(62,'2022-09-03','2022-09-10',7,400,300,5,19,2,5),(63,'2023-01-07','2023-01-16',9,800,200,22,58,5,7),(64,'2023-06-23','2023-06-29',6,1500,1200,7,3,3,1),(65,'2023-08-18','2023-08-25',7,900,700,12,59,3,7),(66,'2024-02-01','2024-02-08',7,2200,1000,3,60,3,2),(67,'2024-05-06','2024-05-12',6,1100,200,6,61,2,1),(68,'2024-07-20','2024-07-26',6,1000,800,4,62,3,7),(69,'2024-09-08','2024-09-16',8,300,700,17,63,3,5),(70,'2025-02-14','2025-02-20',6,1300,100,21,64,2,1),(71,'2025-05-21','2025-05-29',8,1800,1000,3,65,3,2),(72,NULL,NULL,NULL,NULL,NULL,NULL,NULL,7,8),(73,'2022-08-05','2022-08-12',7,500,800,3,66,3,2),(74,'2023-01-01','2023-01-09',8,1000,200,5,67,2,1),(75,'2023-04-15','2023-04-22',7,800,500,11,68,3,2),(76,'2023-06-07','2023-06-14',7,1200,700,6,1,3,1),(77,'2023-09-01','2023-09-10',9,400,300,22,69,8,9),(78,'2023-11-12','2023-11-19',7,600,700,3,70,3,2),(79,'2024-02-05','2024-02-12',7,900,600,7,3,3,1),(80,'2024-05-15','2024-05-22',7,400,400,17,71,3,1),(81,'2024-08-20','2024-08-27',7,1500,1000,4,72,3,1),(82,'2025-01-01','2025-01-08',7,700,800,2,73,3,2),(83,'2025-04-15','2025-04-22',7,100,NULL,21,74,7,1),(84,'2021-06-15','2021-06-20',6,800,500,6,1,3,1),(85,'2021-07-01','2021-07-10',10,500,300,5,66,2,4),(86,'2021-08-10','2021-08-20',11,1200,700,3,26,3,2),(87,'2021-09-01','2021-09-10',9,900,600,7,3,3,1),(88,'2021-10-15','2021-10-20',6,700,200,4,7,5,4),(89,'2021-11-20','2021-11-30',11,300,400,1,21,3,5),(90,'2022-01-01','2022-01-08',8,1000,800,10,75,3,1),(91,'2022-02-14','2022-02-20',7,400,100,17,76,2,4),(92,'2022-03-10','2022-03-20',11,200,350,21,77,3,5),(93,'2022-04-15','2022-04-25',11,1500,300,3,78,5,3),(94,'2022-05-01','2022-05-10',10,800,150,19,79,2,1),(95,'2022-06-15','2022-06-20',5,0,0,6,1,3,1),(96,'2022-09-01','2022-09-10',9,0,0,5,80,2,4),(97,'2022-11-23','2022-12-02',9,0,0,7,3,3,5),(98,'2023-02-14','2023-02-19',5,0,0,1,65,3,1),(99,'2023-05-08','2023-05-14',6,0,0,4,81,5,4),(100,'2023-08-20','2023-08-27',7,0,0,21,82,3,1),(101,'2023-11-12','2023-11-20',8,0,0,17,83,2,5),(102,'2024-01-06','2024-01-14',8,0,0,22,26,3,4),(103,'2024-04-03','2024-04-10',7,0,0,8,84,5,1),(104,'2024-07-22','2024-07-28',6,0,0,3,85,3,3),(105,'2024-10-10','2024-10-17',7,0,0,9,86,2,1),(106,'2022-05-15','2022-05-20',5,1000,800,6,1,3,1),(107,'2022-09-01','2022-09-10',9,800,500,5,66,2,4),(108,'2022-06-20','2022-06-25',5,1200,200,4,81,5,1),(109,'2022-08-12','2022-08-20',8,1500,1200,3,87,3,2),(110,'2022-07-01','2022-07-10',9,300,900,7,25,3,5),(111,'2022-06-10','2022-06-15',5,900,150,1,88,2,1),(112,'2022-09-05','2022-09-12',7,2000,700,2,89,3,3),(113,'2022-05-01','2022-05-08',7,1100,250,21,90,2,1),(114,'2022-07-15','2022-07-22',7,1000,150,23,91,9,4),(115,'2022-08-25','2022-08-30',5,1500,300,10,92,5,1),(116,'2022-09-10','2022-09-15',5,200,500,24,93,3,5),(117,'2022-02-05','2022-02-14',9,1000,700,5,27,3,1),(118,'2022-03-15','2022-03-22',7,1200,500,6,28,2,1),(119,'2022-05-01','2022-05-12',11,800,1000,7,94,3,4),(120,'2022-06-10','2022-06-17',7,900,400,21,3,2,1),(121,'2022-07-20','2022-07-30',10,500,800,3,95,3,5),(122,'2022-08-08','2022-08-16',8,1300,600,11,96,3,1),(123,'2022-09-20','2022-09-30',10,700,900,25,97,3,4),(124,'2022-10-05','2022-10-13',8,1200,700,5,98,3,1),(125,'2022-11-11','2022-11-21',10,900,1000,7,99,3,4),(126,'2022-12-24','2023-01-01',8,400,700,6,100,3,5),(127,'2023-02-10','2023-02-18',8,800,800,3,101,3,1),(128,NULL,NULL,NULL,NULL,NULL,NULL,NULL,7,8),(129,'2023-05-01','2023-05-07',6,5000,2500,6,102,10,1),(130,'2023-05-15','2023-05-22',7,7000,1500,5,103,2,4),(131,'2023-06-01','2023-06-10',9,3000,2000,22,104,8,5),(132,'2023-06-15','2023-06-21',6,6000,3000,7,66,10,1),(133,'2023-07-01','2023-07-08',7,4000,1500,21,25,2,4),(134,'2023-07-15','2023-07-22',7,8000,2500,NULL,7,10,1),(135,'2023-08-01','2023-08-10',9,2500,2000,8,105,8,5),(136,'2023-08-15','2023-08-21',6,5000,3000,18,106,10,1),(137,'2023-09-01','2023-09-08',7,2000,1000,17,107,2,5),(138,'2023-09-15','2023-09-22',7,6000,2500,12,108,10,4),(139,'2023-10-01','2023-10-08',7,7000,2500,26,109,2,1);
/*!40000 ALTER TABLE `trip` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'traveler_trip'
--

--
-- Dumping routines for database 'traveler_trip'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-31 12:22:10
