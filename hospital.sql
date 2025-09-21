/*
SQLyog - Free MySQL GUI v5.13
Host - 5.0.22-community-nt : Database - hospital
*********************************************************************
Server version : 5.0.22-community-nt
*/

SET NAMES utf8;

SET SQL_MODE='';

create database if not exists `hospital`;

USE `hospital`;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';

/*Table structure for table `conditionresult` */

DROP TABLE IF EXISTS `conditionresult`;

CREATE TABLE `conditionresult` (
  `patientid` varchar(200) default NULL,
  `tabletname` varchar(200) default NULL,
  `morning` varchar(200) default NULL,
  `afternoon` varchar(200) default NULL,
  `night` varchar(200) default NULL,
  `description` varchar(200) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `conditionresult` */

insert into `conditionresult` (`patientid`,`tabletname`,`morning`,`afternoon`,`night`,`description`) values ('004','paracitamal','Yes','Yes','No','after eating                            ');

/*Table structure for table `donarlist` */

DROP TABLE IF EXISTS `donarlist`;

CREATE TABLE `donarlist` (
  `username` varchar(200) default NULL,
  `password` varchar(200) default NULL,
  `mobile` varchar(200) default NULL,
  `location` varchar(200) default NULL,
  `place` varchar(200) default NULL,
  `bgroup` varchar(200) default NULL,
  `gender` varchar(200) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `donarlist` */

insert into `donarlist` (`username`,`password`,`mobile`,`location`,`place`,`bgroup`,`gender`) values ('hari','hari','9090909090','hyd','ameerpet','O+','Male');

/*Table structure for table `dregister` */

DROP TABLE IF EXISTS `dregister`;

CREATE TABLE `dregister` (
  `name` varchar(200) default NULL,
  `password` varchar(200) default NULL,
  `emailid` varchar(200) default NULL,
  `mobile` varchar(200) default NULL,
  `qualification` varchar(200) default NULL,
  `specialization` varchar(200) default NULL,
  `gender` varchar(200) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `dregister` */

insert into `dregister` (`name`,`password`,`emailid`,`mobile`,`qualification`,`specialization`,`gender`) values ('muj','muj','muj@gmail.com','9090909090','MBBS','crdolo','Male');

/*Table structure for table `filenames` */

DROP TABLE IF EXISTS `filenames`;

CREATE TABLE `filenames` (
  `sl_no` int(200) NOT NULL auto_increment,
  `patientid` varchar(2000) default NULL,
  `filename` varchar(5000) default NULL,
  PRIMARY KEY  (`sl_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `filenames` */

insert into `filenames` (`sl_no`,`patientid`,`filename`) values (1,'004','Desert.jpg');
insert into `filenames` (`sl_no`,`patientid`,`filename`) values (2,'004','image3.png');
insert into `filenames` (`sl_no`,`patientid`,`filename`) values (3,'002','hai.txt');

/*Table structure for table `healthproblem` */

DROP TABLE IF EXISTS `healthproblem`;

CREATE TABLE `healthproblem` (
  `serial` int(200) NOT NULL auto_increment,
  `condition` varchar(200) default NULL,
  `startedtiming` varchar(200) default NULL,
  `information` varchar(200) default NULL,
  `patientid` varchar(200) default NULL,
  PRIMARY KEY  (`serial`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `healthproblem` */

insert into `healthproblem` (`serial`,`condition`,`startedtiming`,`information`,`patientid`) values (1,'fever','today','fever with headache','004');
insert into `healthproblem` (`serial`,`condition`,`startedtiming`,`information`,`patientid`) values (2,'headache','yesterday','headache with fever','001');

/*Table structure for table `pregister` */

DROP TABLE IF EXISTS `pregister`;

CREATE TABLE `pregister` (
  `sl_no` int(200) NOT NULL auto_increment,
  `id` varchar(200) default NULL,
  `name` varchar(200) default NULL,
  `mobile` varchar(200) default NULL,
  `emailid` varchar(200) default NULL,
  `age` varchar(200) default NULL,
  `bgroup` varchar(200) default NULL,
  `gender` varchar(200) default NULL,
  `location` varchar(200) default NULL,
  `date` varchar(200) default NULL,
  `Timing` varchar(200) default NULL,
  PRIMARY KEY  (`sl_no`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `pregister` */

insert into `pregister` (`sl_no`,`id`,`name`,`mobile`,`emailid`,`age`,`bgroup`,`gender`,`location`,`date`,`Timing`) values (2,'001','prabu','7842923373','null','23','null','null','hyd','15/03/2017','1.00 PM-2.00 PM');
insert into `pregister` (`sl_no`,`id`,`name`,`mobile`,`emailid`,`age`,`bgroup`,`gender`,`location`,`date`,`Timing`) values (3,'002','muj','9898989898','null','22','null','null','ameerpet','16/03/2017','6.00 PM-7.00 PM');
insert into `pregister` (`sl_no`,`id`,`name`,`mobile`,`emailid`,`age`,`bgroup`,`gender`,`location`,`date`,`Timing`) values (4,'003','user','980980989','prabu@gmail.com','22','O+','O+','panjagutta','19/3/2017','5.00 PM-6.00 PM');
insert into `pregister` (`sl_no`,`id`,`name`,`mobile`,`emailid`,`age`,`bgroup`,`gender`,`location`,`date`,`Timing`) values (5,'004','dhana','0989890987','dhana@gmail.com','23','O+','Male','hyderabad','11/03/2017','11.00 AM-12.00 PM');

/*Table structure for table `request` */

DROP TABLE IF EXISTS `request`;

CREATE TABLE `request` (
  `name` varchar(200) default NULL,
  `address` varchar(200) default NULL,
  `mobile` varchar(200) default NULL,
  `location` varchar(200) default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Data for the table `request` */

insert into `request` (`name`,`address`,`mobile`,`location`) values ('kiruba hospital','hyd,ameerpet','9090909090','big bazaar');

SET SQL_MODE=@OLD_SQL_MODE;