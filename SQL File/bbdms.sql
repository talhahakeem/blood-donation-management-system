

CREATE DATABASE IF NOT EXISTS `bbdms`;
USE `bbdms`;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;

-- -----------------------------
-- Admin Table
-- -----------------------------
CREATE TABLE `tbladmin` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `AdminName` varchar(120) DEFAULT NULL,
  `UserName` varchar(120) DEFAULT NULL,
  `MobileNumber` char(11) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `Password` varchar(200) DEFAULT NULL,
  `AdminRegdate` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `tbladmin` 
(`AdminName`,`UserName`,`MobileNumber`,`Email`,`Password`) VALUES
('Muhammad Talha Hakeem', 'admin', '03123456789', 'talha.admin@bbdms.pk', 
'202cb962ac59075b964b07152d234b70'); -- password = 123


-- -----------------------------
-- Blood Donors Table
-- -----------------------------
CREATE TABLE `tblblooddonars` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `FullName` varchar(100) DEFAULT NULL,
  `MobileNumber` char(11) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `Gender` varchar(20) DEFAULT NULL,
  `Age` int(11) DEFAULT NULL,
  `BloodGroup` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Message` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(1) DEFAULT 1,
  `Password` varchar(250) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `tblblooddonars`
(`FullName`,`MobileNumber`,`EmailId`,`Gender`,`Age`,`BloodGroup`,`Address`,`Message`,`Password`)
VALUES
('Muhammad Talha Hakeem', '03004567890', 'talha.hakeem@donor.pk', 'Male', 23, 'A+', 
 'DHA Phase 5, Lahore', 
 'Available for donation. Please contact if urgently needed.',
 '202cb962ac59075b964b07152d234b70'),

('Hussain Ahmed', '03211223344', 'hussain.ahmed@donor.pk', 'Male', 27, 'O-', 
 'Johar Town, Lahore', 
 'Feel free to reach out in case of emergency blood requirement.',
 '202cb962ac59075b964b07152d234b70'),

('Ayesha Khan', '03001234567', 'ayesha.khan@donor.pk', 'Female', 29, 'B+', 
 'Gulberg III, Lahore', 
 'Willing to donate and assist during critical situations.',
 '202cb962ac59075b964b07152d234b70'),

('Ahmed Raza', '03111222333', 'ahmed.raza@donor.pk', 'Male', 31, 'AB+', 
 'Bahria Town, Lahore', 
 'Contact me directly when blood is required. Ready to assist.',
 '202cb962ac59075b964b07152d234b70');


-- -----------------------------
-- Blood Groups Table
-- -----------------------------
CREATE TABLE `tblbloodgroup` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `BloodGroup` varchar(20) DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `tblbloodgroup` (`BloodGroup`) VALUES
('A+'), ('A-'), ('B+'), ('B-'), ('O+'), ('O-'), ('AB+'), ('AB-');


-- -----------------------------
-- Blood Requirer Table
-- -----------------------------
CREATE TABLE `tblbloodrequirer` (
  `ID` int(10) NOT NULL AUTO_INCREMENT,
  `BloodDonarID` int(10) DEFAULT NULL,
  `name` varchar(250) DEFAULT NULL,
  `EmailId` varchar(250) DEFAULT NULL,
  `ContactNumber` char(11) DEFAULT NULL,
  `BloodRequirefor` varchar(250) DEFAULT NULL,
  `Message` mediumtext DEFAULT NULL,
  `ApplyDate` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `tblbloodrequirer`
(`BloodDonarID`,`name`,`EmailId`,`ContactNumber`,`BloodRequirefor`,`Message`)
VALUES
(1, 'Hussain', 'hussain.request@bbdms.pk', '03214567890', 'Father', 
 'Requesting urgent blood assistance. Kindly respond at the earliest.'),

(2, 'Talha', 'talha.request@bbdms.pk', '03007894561', 'Mother',
 'Immediate blood support is required for a critical condition.'),

(3, 'Ayesha Khan', 'patient.family@bbdms.pk', '03110022003', 'Brother',
 'Looking for a suitable donor for an emergency requirement.');


-- -----------------------------
-- Contact Info
-- -----------------------------
CREATE TABLE `tblcontactusinfo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `Address` text DEFAULT NULL,
  `EmailId` varchar(255) DEFAULT NULL,
  `ContactNo` char(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `tblcontactusinfo`
(`Address`,`EmailId`,`ContactNo`)
VALUES
('Head Office: Gulberg III, Lahore, Pakistan.', 
 'support@bbdms.pk', 
 '04235678901');


-- -----------------------------
-- Contact Queries
-- -----------------------------
CREATE TABLE `tblcontactusquery` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `EmailId` varchar(120) DEFAULT NULL,
  `ContactNumber` char(11) DEFAULT NULL,
  `Message` longtext DEFAULT NULL,
  `PostingDate` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `tblcontactusquery`
(`name`,`EmailId`,`ContactNumber`,`Message`)
VALUES
('Talha', 'talha.query@bbdms.pk', '03004567812',
 'I would like to inquire about the blood donation process. Please guide.'),

('Hussain', 'hussain.query@bbdms.pk', '03211223344',
 'Seeking information regarding donor eligibility and available groups.');


-- -----------------------------
-- Pages Table
-- -----------------------------
CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `PageName` varchar(255) DEFAULT NULL,
  `type` varchar(255) NOT NULL DEFAULT '',
  `detail` longtext NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8;

INSERT INTO `tblpages`
(`PageName`,`type`,`detail`)
VALUES
('Why Become Donor', 'donor',
 'Donating blood is a noble act that saves countless lives. Your contribution supports patients during surgeries, accidents, and emergencies. Every donation strengthens our community and ensures timely medical support.'),

('About Us', 'aboutus',
 'Our Blood Bank and Donor Management System connects voluntary donors with people in urgent need across Lahore. We are committed to safety, transparency, and timely availability of blood to save lives.');

COMMIT;
