-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 16, 2025 at 12:43 PM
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
-- Database: `ta flo de ri'o`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_EnrollLearner` (IN `p_learner_id` INT, IN `p_course_id` INT, IN `p_instructor_id` INT)   BEGIN
    -- Start the "Safety Wrapper" (ACID)
    START TRANSACTION;

    -- Check if the student is already enrolled (Business Logic)
    IF EXISTS (SELECT * FROM enrollment WHERE learner_id = p_learner_id AND course_id = p_course_id) THEN
        -- If yes, CANCEL everything! (Atomicity)
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Learner is already enrolled in this course.';
    ELSE
        -- If no, INSERT the record safely
        INSERT INTO enrollment (learner_id, course_id, instructor_id)
        VALUES (p_learner_id, p_course_id, p_instructor_id);
        
        -- SAVE the work permanently (Durability)
        COMMIT;
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `coding_activities`
--

CREATE TABLE `coding_activities` (
  `activity_id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `problem_description` text DEFAULT NULL,
  `sample_code` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `coding_activities`
--

INSERT INTO `coding_activities` (`activity_id`, `module_id`, `problem_description`, `sample_code`) VALUES
(1, 2, 'Draw an ER Diagram for a School System.', '-- Use a tool like Draw.io'),
(2, 4, 'Normalize a table from 1NF to 3NF.', 'SELECT * FROM UnnormalizedData;'),
(3, 6, 'Write a script to CREATE three related tables.', 'CREATE TABLE Students (...);'),
(4, 8, 'Perform a LEFT JOIN between Users and Orders.', 'SELECT * FROM Users u LEFT JOIN Orders o...'),
(5, 10, 'Wrap two UPDATE statements in a Transaction.', 'BEGIN TRANSACTION; ... COMMIT;'),
(6, 12, 'Create a View showing only active customers.', 'CREATE VIEW ActiveCust AS SELECT * FROM Customers WHERE status = 1;'),
(7, 14, 'Write a Function to calculate tax.', 'CREATE FUNCTION CalcTax(@amt INT) RETURNS INT...'),
(8, 16, 'Create a Cursor to loop through products.', 'DECLARE cursor_product CURSOR FOR...'),
(9, 18, 'Create a new User and GRANT SELECT permissions.', 'CREATE USER \'intern\'... GRANT SELECT ON...'),
(10, 20, 'Use RANK() to find top 3 salespeople.', 'SELECT name, RANK() OVER (ORDER BY sales DESC)...'),
(11, 22, 'Write a program to check if a number is Prime.', 'if num > 1: for i in range...'),
(12, 24, 'Create a loop that prints the Fibonacci sequence.', 'a, b = 0, 1; while a < 10...'),
(13, 26, 'Create a List of names and sort them A-Z.', 'names = [\"Zed\", \"Ali\"]; names.sort()'),
(14, 28, 'Write a script to append text to a log file.', 'with open(\"log.txt\", \"a\") as f...'),
(15, 30, 'Create a Class \"Dog\" with a method \"bark\".', 'class Dog: def bark(self): print(\"Woof\")'),
(16, 32, 'Create a CSS Grid layout with a sidebar.', '.container { display: grid; ... }'),
(17, 34, 'Select a button and add a Click Event Listener.', 'btn.addEventListener(\"click\", function()...'),
(18, 36, 'Create a generic \"useFetch\" React Hook.', 'function useFetch(url) { ... }'),
(19, 38, 'Set up a basic Express server on Port 3000.', 'const app = express(); app.listen(3000);'),
(20, 40, 'Fetch data from an API and display it.', 'axios.get(\"/api/users\").then(res => ...)'),
(21, 42, 'Implement a dynamic array resizing logic.', 'if size == capacity: new_arr = [None] * 2 * capacity'),
(22, 44, 'Implement a Stack \"Push\" operation.', 'stack.append(item)'),
(23, 46, 'Write a recursive function for Factorial.', 'def fact(n): return 1 if n==0 else n*fact(n-1)'),
(24, 48, 'Implement the Bubble Sort algorithm.', 'for i in range(n): for j in range...'),
(25, 50, 'Traverse a Graph using BFS.', 'queue = [start_node]; visited.add(start_node)'),
(26, 52, 'Draw a process state transition diagram.', '-- New -> Ready -> Run -> Terminate'),
(27, 54, 'Simulate two threads printing numbers.', 'Thread t1 = new Thread(task); t1.start();'),
(28, 56, 'Calculate total memory using Segmentation.', '-- Segment 1: 500kb, Segment 2: 200kb...'),
(29, 58, 'Format a disk partition using command line.', 'mkfs.ext4 /dev/sdb1'),
(30, 60, 'Write a pseudo-code for an Interrupt Handler.', 'save_registers(); execute_ISR(); restore_registers();'),
(31, 62, 'Capture packets using Wireshark (simulation).', '-- Filter by \"tcp.port == 80\"'),
(32, 64, 'Configure a firewall rule to block Ping.', 'iptables -A INPUT -p icmp -j DROP'),
(33, 66, 'Set up a Snort rule to detect intruders.', 'alert tcp any any -> any 80 (msg:\"Intrusion\";)'),
(34, 68, 'Crack a WEP key (theoretical steps).', '-- airodump-ng... aircrack-ng...'),
(35, 70, 'Generate an SSH Key pair.', 'ssh-keygen -t rsa -b 4096'),
(36, 72, 'Normalize a dataset using Min-Max Scaling.', 'scaled_x = (x - min) / (max - min)'),
(37, 74, 'Train a Logistic Regression model.', 'model.fit(X_train, y_train)'),
(38, 76, 'Visualize a Decision Tree.', 'export_graphviz(clf, out_file=None)'),
(39, 78, 'Cluster data points using K-Means.', 'kmeans = KMeans(n_clusters=3)'),
(40, 80, 'Calculate Accuracy from a Confusion Matrix.', 'accuracy = (TP + TN) / Total'),
(41, 82, 'Identify Social Engineering flags in an email.', '-- Look for: Urgency, Suspicious Links, Bad Grammar'),
(42, 84, 'Hash a password using SHA-256.', 'import hashlib; hashlib.sha256(b\"pass\").hexdigest()'),
(43, 86, 'Demonstrate an SQL Injection payload.', '\' UNION SELECT username, password FROM users --'),
(44, 88, 'Encrypt a file using AES.', 'openssl enc -aes-256-cbc -in secret.txt...'),
(45, 90, 'Audit a password policy for compliance.', '-- Check min length, complexity, expiry'),
(46, 92, 'Draw a diagram of a Hybrid Cloud.', '-- On-prem servers connecting to AWS VPC'),
(47, 94, 'Upload a file to S3 using Python (Boto3).', 's3.upload_file(\"file.txt\", \"bucket\", \"file.txt\")'),
(48, 96, 'Create an IAM User with Read-Only access.', '{ \"Action\": \"s3:Get*\", \"Effect\": \"Allow\"... }'),
(49, 98, 'Configure an Application Load Balancer.', '-- Target Group -> Port 80 -> Instances'),
(50, 100, 'Write a simple Lambda function \"Hello World\".', 'def lambda_handler(event, context): return \"Hello\"');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `course_id` int(11) NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `course_name`, `description`) VALUES
(1, 'Database Management Systems', 'Core concepts of relational databases, ER diagrams, and normalization.'),
(2, 'Advanced SQL & Optimization', 'Complex queries, stored procedures, triggers, and performance tuning.'),
(3, 'Python Programming', 'From basics to object-oriented programming in Python.'),
(4, 'Web Development (MERN Stack)', 'Full-stack development using MongoDB, Express, React, and Node.js.'),
(5, 'Data Structures & Algorithms', 'Fundamental structures, sorting, searching, and complexity analysis.'),
(6, 'Operating Systems', 'Process management, memory management, file systems, and concurrency.'),
(7, 'Network Security', 'Protocols, firewalls, VPNs, and securing network infrastructure.'),
(8, 'Machine Learning', 'Supervised and unsupervised learning, regression, and neural networks.'),
(9, 'Cybersecurity', 'Threat analysis, encryption, ethical hacking, and risk management.'),
(10, 'Cloud Computing (AWS)', 'Cloud architecture, EC2, S3, and serverless computing concepts.');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment`
--

CREATE TABLE `enrollment` (
  `enrollment_id` int(11) NOT NULL,
  `learner_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `instructor_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollment`
--

INSERT INTO `enrollment` (`enrollment_id`, `learner_id`, `course_id`, `instructor_id`) VALUES
(1, 1, 1, 1),
(2, 2, 1, 1),
(3, 3, 1, 1),
(4, 4, 1, 1),
(5, 5, 1, 1),
(6, 6, 2, 2),
(7, 7, 2, 2),
(8, 8, 2, 2),
(9, 9, 2, 2),
(10, 10, 2, 2),
(11, 11, 3, 3),
(12, 12, 3, 3),
(13, 13, 3, 3),
(14, 14, 3, 3),
(15, 15, 3, 3),
(16, 16, 4, 4),
(17, 17, 4, 4),
(18, 18, 4, 4),
(19, 19, 4, 4),
(20, 20, 4, 4),
(21, 21, 5, 5),
(22, 22, 5, 5),
(23, 23, 5, 5),
(24, 24, 5, 5),
(25, 25, 5, 5),
(26, 26, 6, 6),
(27, 27, 6, 6),
(28, 28, 6, 6),
(29, 29, 6, 6),
(30, 30, 6, 6),
(31, 31, 7, 7),
(32, 32, 7, 7),
(33, 33, 7, 7),
(34, 34, 7, 7),
(35, 35, 7, 7),
(36, 36, 8, 8),
(37, 37, 8, 8),
(38, 38, 8, 8),
(39, 39, 8, 8),
(40, 40, 8, 8),
(41, 41, 9, 9),
(42, 42, 9, 9),
(43, 43, 9, 9),
(44, 44, 9, 9),
(45, 45, 9, 9),
(46, 46, 10, 10),
(47, 47, 10, 10),
(48, 48, 10, 10),
(49, 49, 10, 10),
(50, 50, 10, 10);

-- --------------------------------------------------------

--
-- Table structure for table `instructors`
--

CREATE TABLE `instructors` (
  `instructor_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `specialty` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instructors`
--

INSERT INTO `instructors` (`instructor_id`, `user_id`, `first_name`, `last_name`, `middle_name`, `specialty`) VALUES
(1, 51, 'Robert', 'Turner', 'Alan', 'Database Management Systems'),
(2, 52, 'Jennifer', 'Phillips', 'Ann', 'Advanced SQL & Optimization'),
(3, 53, 'Michael', 'Campbell', 'John', 'Python Programming'),
(4, 54, 'Linda', 'Parker', 'Marie', 'Web Development (MERN Stack)'),
(5, 55, 'David', 'Evans', 'Paul', 'Data Structures & Algorithms'),
(6, 56, 'Elizabeth', 'Edwards', 'Jane', 'Operating Systems'),
(7, 57, 'Richard', 'Collins', 'Lee', 'Network Security'),
(8, 58, 'Barbara', 'Stewart', 'Jo', 'Machine Learning'),
(9, 59, 'Joseph', 'Sanchez', 'Luis', 'Cybersecurity'),
(10, 60, 'Susan', 'Morris', 'Beth', 'Cloud Computing (AWS)'),
(11, 61, 'Thomas', 'Rogers', 'Mark', 'Relational Databases'),
(12, 62, 'Jessica', 'Reed', 'Lynn', 'Back-end Development'),
(13, 63, 'Charles', 'Cook', 'David', 'Java Programming'),
(14, 64, 'Sarah', 'Morgan', 'Kay', 'Front-end Frameworks'),
(15, 65, 'Christopher', 'Bell', 'James', 'System Analysis'),
(16, 66, 'Karen', 'Murphy', 'Sue', 'Linux Administration'),
(17, 67, 'Daniel', 'Bailey', 'Ray', 'Artificial Intelligence'),
(18, 68, 'Nancy', 'Rivera', 'Jean', 'Ethical Hacking'),
(19, 69, 'Matthew', 'Cooper', 'Scott', 'Big Data Analytics'),
(20, 70, 'Lisa', 'Richardson', 'Mae', 'DevOps Engineering'),
(21, 71, 'Anthony', 'Cox', 'Peter', 'Software Engineering'),
(22, 72, 'Betty', 'Howard', 'Lou', 'Mobile App Development'),
(23, 73, 'Mark', 'Ward', 'Allen', 'Computer Graphics'),
(24, 74, 'Margaret', 'Torres', 'Rose', 'Information Systems'),
(25, 75, 'Donald', 'Peterson', 'Carl', 'NoSQL Databases'),
(26, 76, 'Sandra', 'Gray', 'Hope', 'Blockchain Technology'),
(27, 77, 'Steven', 'Ramirez', 'Jose', 'IT Project Management'),
(28, 78, 'Ashley', 'James', 'Faye', 'UI/UX Design'),
(29, 79, 'Paul', 'Watson', 'Earl', 'Embedded Systems'),
(30, 80, 'Kimberly', 'Brooks', 'Lee', 'Game Development'),
(31, 81, 'Andrew', 'Kelly', 'Dean', 'Data Mining'),
(32, 82, 'Donna', 'Sanders', 'Ann', 'Computer Architecture'),
(33, 83, 'Joshua', 'Price', 'Glen', 'Digital Logic Design'),
(34, 84, 'Michelle', 'Bennett', 'Joy', 'Automata Theory'),
(35, 85, 'Kenneth', 'Wood', 'Ross', 'Compiler Construction'),
(36, 86, 'Carol', 'Barnes', 'May', 'Human-Computer Interaction'),
(37, 87, 'Kevin', 'Ross', 'Todd', 'Internet of Things (IoT)'),
(38, 88, 'Amanda', 'Henderson', 'Grace', 'Cryptography'),
(39, 89, 'Brian', 'Coleman', 'Neil', 'Distributed Systems'),
(40, 90, 'Melissa', 'Jenkins', 'Ruth', 'Virtualization'),
(41, 91, 'George', 'Perry', 'Ivan', 'Natural Language Processing'),
(42, 92, 'Deborah', 'Powell', 'Gail', 'Computer Vision'),
(43, 93, 'Timothy', 'Long', 'Eric', 'Robotics'),
(44, 94, 'Stephanie', 'Patterson', 'Dawn', 'Bioinformatics'),
(45, 95, 'Jason', 'Hughes', 'Cole', 'Quantum Computing Basics'),
(46, 96, 'Rebecca', 'Flores', 'Eve', 'Agile Methodologies'),
(47, 97, 'Jeffrey', 'Washington', 'Leo', 'Software Testing & QA'),
(48, 98, 'Laura', 'Butler', 'Iris', 'Business Intelligence'),
(49, 99, 'Ryan', 'Simmons', 'Jay', 'Deep Learning'),
(50, 100, 'Cynthia', 'Foster', 'Vera', 'Cloud Architecture (Azure)');

-- --------------------------------------------------------

--
-- Table structure for table `learners`
--

CREATE TABLE `learners` (
  `learner_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) DEFAULT NULL,
  `age` int(11) DEFAULT NULL CHECK (`age` > 7)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `learners`
--

INSERT INTO `learners` (`learner_id`, `user_id`, `first_name`, `last_name`, `middle_name`, `age`) VALUES
(1, 1, 'James', 'Smith', 'Arthur', 21),
(2, 2, 'Olivia', 'Johnson', 'Marie', 22),
(3, 3, 'Liam', 'Williams', 'Thomas', 19),
(4, 4, 'Emma', 'Brown', 'Rose', 20),
(5, 5, 'Noah', 'Jones', 'Alexander', 23),
(6, 6, 'Ava', 'Garcia', 'Grace', 21),
(7, 7, 'William', 'Miller', 'John', 24),
(8, 8, 'Sophia', 'Davis', 'Elizabeth', 20),
(9, 9, 'Elijah', 'Rodriguez', 'Michael', 18),
(10, 10, 'Isabella', 'Martinez', 'Anne', 22),
(11, 11, 'Lucas', 'Hernandez', 'Daniel', 25),
(12, 12, 'Mia', 'Lopez', 'Claire', 19),
(13, 13, 'Benjamin', 'Gonzalez', 'Joseph', 21),
(14, 14, 'Charlotte', 'Wilson', 'Louise', 20),
(15, 15, 'Henry', 'Anderson', 'David', 23),
(16, 16, 'Amelia', 'Thomas', 'Jane', 22),
(17, 17, 'Alexander', 'Taylor', 'James', 26),
(18, 18, 'Harper', 'Moore', 'Lee', 21),
(19, 19, 'Sebastian', 'Jackson', 'Robert', 19),
(20, 20, 'Evelyn', 'Martin', 'Faye', 20),
(21, 21, 'Jack', 'Lee', 'William', 24),
(22, 22, 'Abigail', 'Perez', 'Hope', 22),
(23, 23, 'Owen', 'Thompson', 'Edward', 21),
(24, 24, 'Emily', 'White', 'Sue', 23),
(25, 25, 'Theodore', 'Harris', 'George', 19),
(26, 26, 'Ella', 'Sanchez', 'May', 20),
(27, 27, 'Wyatt', 'Clark', 'Henry', 25),
(28, 28, 'Scarlett', 'Ramirez', 'Joy', 21),
(29, 29, 'Jayden', 'Lewis', 'Charles', 22),
(30, 30, 'Grace', 'Robinson', 'Ann', 20),
(31, 31, 'Dylan', 'Walker', 'Paul', 24),
(32, 32, 'Chloe', 'Young', 'Lynn', 19),
(33, 33, 'Grayson', 'Allen', 'Mark', 23),
(34, 34, 'Victoria', 'King', 'Marie', 21),
(35, 35, 'Levi', 'Wright', 'Scott', 20),
(36, 36, 'Riley', 'Scott', 'Jean', 22),
(37, 37, 'Isaac', 'Torres', 'Ryan', 25),
(38, 38, 'Aria', 'Nguyen', 'Kim', 18),
(39, 39, 'Gabriel', 'Hill', 'Patrick', 21),
(40, 40, 'Zoey', 'Flores', 'Belle', 20),
(41, 41, 'Julian', 'Green', 'Adam', 23),
(42, 42, 'Penelope', 'Adams', 'Rose', 22),
(43, 43, 'Mateo', 'Nelson', 'Luis', 24),
(44, 44, 'Lila', 'Baker', 'June', 21),
(45, 45, 'Anthony', 'Hall', 'Steven', 19),
(46, 46, 'Layla', 'Rivera', 'Faith', 20),
(47, 47, 'Jaxon', 'Campbell', 'Peter', 22),
(48, 48, 'Nora', 'Mitchell', 'Kate', 23),
(49, 49, 'Lincoln', 'Carter', 'Ray', 21),
(50, 50, 'Hazel', 'Roberts', 'Mae', 20);

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `module_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`module_id`, `course_id`, `title`, `content`) VALUES
(1, 1, 'Introduction to DBMS', 'File systems vs Database systems.'),
(2, 1, 'ER Modeling', 'Entities, attributes, and relationships.'),
(3, 1, 'Relational Model', 'Keys, schemas, and constraints.'),
(4, 1, 'Normalization', '1NF, 2NF, 3NF and BCNF.'),
(5, 1, 'SQL Basics', 'SELECT, FROM, WHERE clauses.'),
(6, 1, 'DDL Commands', 'CREATE, ALTER, DROP tables.'),
(7, 1, 'DML Operations', 'INSERT, UPDATE, DELETE data.'),
(8, 1, 'Joins and Unions', 'Inner, Outer, Left, Right joins.'),
(9, 1, 'Indexing', 'Clustered vs Non-clustered indexes.'),
(10, 1, 'Transaction Management', 'ACID properties.'),
(11, 2, 'Subqueries', 'Nested and Correlated subqueries.'),
(12, 2, 'Views', 'Creating and managing virtual tables.'),
(13, 2, 'Stored Procedures', 'Writing reusable SQL scripts.'),
(14, 2, 'User Defined Functions', 'Scalar and Table-valued functions.'),
(15, 2, 'Triggers', 'Automating database actions.'),
(16, 2, 'Cursors', 'Row-by-row processing.'),
(17, 2, 'Query Optimization', 'Reading execution plans.'),
(18, 2, 'Database Security', 'Granting and Revoking permissions.'),
(19, 2, 'Backup Strategies', 'Full, Differential, and Log backups.'),
(20, 2, 'Window Functions', 'Ranking and partitioning data.'),
(21, 3, 'Python Setup', 'Installing Python and IDEs.'),
(22, 3, 'Variables & Data Types', 'Strings, Integers, Booleans.'),
(23, 3, 'Control Flow', 'If, Else, Elif statements.'),
(24, 3, 'Loops', 'For and While loops.'),
(25, 3, 'Functions', 'Parameters and Return values.'),
(26, 3, 'Lists & Tuples', 'Managing collections of data.'),
(27, 3, 'Dictionaries', 'Key-Value pair logic.'),
(28, 3, 'File Handling', 'Reading and writing text files.'),
(29, 3, 'Error Handling', 'Try, Except, Finally blocks.'),
(30, 3, 'OOP Basics', 'Classes and Objects.'),
(31, 4, 'HTML5 Fundamentals', 'Structure and semantic tags.'),
(32, 4, 'CSS3 Styling', 'Flexbox and Grid layouts.'),
(33, 4, 'JavaScript ES6', 'Let, Const, Arrow functions.'),
(34, 4, 'DOM Manipulation', 'Interacting with HTML elements.'),
(35, 4, 'React Basics', 'Components and Props.'),
(36, 4, 'React Hooks', 'UseState and UseEffect.'),
(37, 4, 'Node.js Intro', 'Runtime environment basics.'),
(38, 4, 'Express Routing', 'Handling GET/POST requests.'),
(39, 4, 'MongoDB Basics', 'NoSQL document structure.'),
(40, 4, 'Connecting Full Stack', 'Axios and API calls.'),
(41, 5, 'Big O Notation', 'Time and Space complexity.'),
(42, 5, 'Arrays', 'Static vs Dynamic arrays.'),
(43, 5, 'Linked Lists', 'Singly and Doubly linked lists.'),
(44, 5, 'Stacks', 'LIFO operations.'),
(45, 5, 'Queues', 'FIFO operations.'),
(46, 5, 'Hash Tables', 'Hashing and collisions.'),
(47, 5, 'Recursion', 'Base cases and recursive calls.'),
(48, 5, 'Sorting Algorithms', 'Bubble, Merge, and Quick sort.'),
(49, 5, 'Binary Search Trees', 'Tree traversal methods.'),
(50, 5, 'Graphs', 'BFS and DFS algorithms.'),
(51, 6, 'OS Overview', 'Kernel vs User mode.'),
(52, 6, 'Process Lifecycle', 'New, Ready, Run, Wait, Terminate.'),
(53, 6, 'CPU Scheduling', 'Round Robin and Priority scheduling.'),
(54, 6, 'Threads', 'Multithreading concepts.'),
(55, 6, 'Deadlocks', 'Prevention and Avoidance.'),
(56, 6, 'Memory Management', 'Paging and Segmentation.'),
(57, 6, 'Virtual Memory', 'Demand paging and swapping.'),
(58, 6, 'File Systems', 'NTFS, FAT32, ext4.'),
(59, 6, 'Disk Scheduling', 'SCAN and C-SCAN algorithms.'),
(60, 6, 'I/O Management', 'Interrupts and DMA.'),
(61, 7, 'OSI Model', 'The 7 layers of networking.'),
(62, 7, 'TCP/IP', 'Handshakes and packet flow.'),
(63, 7, 'IP Addressing', 'IPv4, IPv6, and Subnetting.'),
(64, 7, 'Firewalls', 'Packet filtering vs Stateful inspection.'),
(65, 7, 'VPNs', 'Tunneling protocols.'),
(66, 7, 'IDS vs IPS', 'Detection vs Prevention systems.'),
(67, 7, 'Cryptography Basics', 'Symmetric vs Asymmetric keys.'),
(68, 7, 'Wireless Security', 'WPA2 vs WPA3.'),
(69, 7, 'Network Attacks', 'DDoS and Man-in-the-Middle.'),
(70, 7, 'Secure Protocols', 'SSH, HTTPS, SFTP.'),
(71, 8, 'Intro to AI/ML', 'Definitions and history.'),
(72, 8, 'Data Preprocessing', 'Cleaning and normalizing data.'),
(73, 8, 'Supervised Learning', 'Regression and Classification.'),
(74, 8, 'Linear Regression', 'Cost functions and Gradient Descent.'),
(75, 8, 'Logistic Regression', 'Binary classification logic.'),
(76, 8, 'Decision Trees', 'Entropy and Information Gain.'),
(77, 8, 'Random Forests', 'Ensemble learning methods.'),
(78, 8, 'Unsupervised Learning', 'K-Means Clustering.'),
(79, 8, 'Neural Networks', 'Perceptrons and layers.'),
(80, 8, 'Model Evaluation', 'Precision, Recall, and F1 Score.'),
(81, 9, 'CIA Triad', 'Confidentiality, Integrity, Availability.'),
(82, 9, 'Social Engineering', 'Phishing and Pretexting.'),
(83, 9, 'Malware Analysis', 'Viruses, Worms, Trojans.'),
(84, 9, 'Password Cracking', 'Brute force vs Dictionary attacks.'),
(85, 9, 'Web Vulns', 'OWASP Top 10 overview.'),
(86, 9, 'SQL Injection', 'Exploiting database inputs.'),
(87, 9, 'XSS Attacks', 'Cross-site scripting.'),
(88, 9, 'Encryption Standards', 'AES, RSA, SHA hashing.'),
(89, 9, 'Incident Response', 'Steps to handle a breach.'),
(90, 9, 'Compliance', 'GDPR and HIPAA basics.'),
(91, 10, 'Cloud Service Models', 'IaaS, PaaS, SaaS.'),
(92, 10, 'Deployment Models', 'Public, Private, Hybrid.'),
(93, 10, 'AWS EC2', 'Virtual servers in the cloud.'),
(94, 10, 'AWS S3', 'Object storage buckets.'),
(95, 10, 'AWS RDS', 'Managed relational databases.'),
(96, 10, 'IAM', 'Identity and Access Management.'),
(97, 10, 'VPC Networking', 'Subnets and Gateways.'),
(98, 10, 'Load Balancing', 'Distributing traffic via ELB.'),
(99, 10, 'Auto Scaling', 'Dynamic resource adjustment.'),
(100, 10, 'Serverless (Lambda)', 'Running code without servers.');

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `quiz_id` int(11) NOT NULL,
  `course_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quizzes`
--

INSERT INTO `quizzes` (`quiz_id`, `course_id`, `title`) VALUES
(1, 1, 'Final Exam: Database Management Systems'),
(2, 2, 'Assessment: Advanced SQL Concepts'),
(3, 3, 'Python Programming Certification Quiz'),
(4, 4, 'Full Stack Web Dev Challenge'),
(5, 5, 'Data Structures Competency Test'),
(6, 6, 'Operating Systems Knowledge Check'),
(7, 7, 'Network Security Essentials Quiz'),
(8, 8, 'Machine Learning Basics Exam'),
(9, 9, 'Cybersecurity Defensive Tactics Quiz'),
(10, 10, 'AWS Cloud Practitioner Mock Exam');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `attempt_id` int(11) NOT NULL,
  `learner_id` int(11) NOT NULL,
  `quiz_id` int(11) NOT NULL,
  `score` int(11) DEFAULT NULL CHECK (`score` between 0 and 100),
  `date_taken` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quiz_attempts`
--

INSERT INTO `quiz_attempts` (`attempt_id`, `learner_id`, `quiz_id`, `score`, `date_taken`) VALUES
(1, 1, 1, 75, '2023-09-01'),
(2, 1, 1, 85, '2023-09-05'),
(3, 1, 1, 95, '2023-09-10'),
(4, 2, 1, 60, '2023-09-02'),
(5, 2, 1, 70, '2023-09-06'),
(6, 2, 1, 80, '2023-09-11'),
(7, 3, 1, 88, '2023-09-01'),
(8, 3, 1, 92, '2023-09-05'),
(9, 3, 1, 100, '2023-09-10'),
(10, 4, 1, 55, '2023-09-03'),
(11, 4, 1, 65, '2023-09-07'),
(12, 4, 1, 75, '2023-09-12'),
(13, 5, 1, 80, '2023-09-04'),
(14, 5, 1, 85, '2023-09-08'),
(15, 5, 1, 90, '2023-09-13'),
(16, 6, 2, 70, '2023-10-01'),
(17, 6, 2, 80, '2023-10-05'),
(18, 6, 2, 90, '2023-10-10'),
(19, 7, 2, 65, '2023-10-02'),
(20, 7, 2, 75, '2023-10-06'),
(21, 7, 2, 85, '2023-10-11'),
(22, 8, 2, 90, '2023-10-01'),
(23, 8, 2, 95, '2023-10-05'),
(24, 8, 2, 98, '2023-10-10'),
(25, 9, 2, 50, '2023-10-03'),
(26, 9, 2, 60, '2023-10-07'),
(27, 9, 2, 70, '2023-10-12'),
(28, 10, 2, 82, '2023-10-04'),
(29, 10, 2, 88, '2023-10-08'),
(30, 10, 2, 94, '2023-10-13'),
(31, 11, 3, 76, '2023-11-01'),
(32, 11, 3, 84, '2023-11-05'),
(33, 11, 3, 91, '2023-11-10'),
(34, 12, 3, 62, '2023-11-02'),
(35, 12, 3, 72, '2023-11-06'),
(36, 12, 3, 81, '2023-11-11'),
(37, 13, 3, 89, '2023-11-01'),
(38, 13, 3, 93, '2023-11-05'),
(39, 13, 3, 99, '2023-11-10'),
(40, 14, 3, 58, '2023-11-03'),
(41, 14, 3, 68, '2023-11-07'),
(42, 14, 3, 78, '2023-11-12'),
(43, 15, 3, 83, '2023-11-04'),
(44, 15, 3, 87, '2023-11-08'),
(45, 15, 3, 92, '2023-11-13'),
(46, 16, 4, 75, '2023-09-15'),
(47, 16, 4, 85, '2023-09-18'),
(48, 16, 4, 95, '2023-09-22'),
(49, 17, 4, 66, '2023-09-15'),
(50, 17, 4, 76, '2023-09-18'),
(51, 17, 4, 86, '2023-09-22'),
(52, 18, 4, 91, '2023-09-15'),
(53, 18, 4, 96, '2023-09-18'),
(54, 18, 4, 99, '2023-09-22'),
(55, 19, 4, 55, '2023-09-15'),
(56, 19, 4, 65, '2023-09-18'),
(57, 19, 4, 75, '2023-09-22'),
(58, 20, 4, 80, '2023-09-15'),
(59, 20, 4, 86, '2023-09-18'),
(60, 20, 4, 93, '2023-09-22'),
(61, 21, 5, 70, '2023-10-15'),
(62, 21, 5, 75, '2023-10-18'),
(63, 21, 5, 80, '2023-10-22'),
(64, 22, 5, 60, '2023-10-15'),
(65, 22, 5, 68, '2023-10-18'),
(66, 22, 5, 78, '2023-10-22'),
(67, 23, 5, 85, '2023-10-15'),
(68, 23, 5, 90, '2023-10-18'),
(69, 23, 5, 95, '2023-10-22'),
(70, 24, 5, 52, '2023-10-15'),
(71, 24, 5, 62, '2023-10-18'),
(72, 24, 5, 72, '2023-10-22'),
(73, 25, 5, 78, '2023-10-15'),
(74, 25, 5, 84, '2023-10-18'),
(75, 25, 5, 89, '2023-10-22'),
(76, 26, 6, 73, '2023-11-15'),
(77, 26, 6, 83, '2023-11-18'),
(78, 26, 6, 93, '2023-11-22'),
(79, 27, 6, 64, '2023-11-15'),
(80, 27, 6, 74, '2023-11-18'),
(81, 27, 6, 84, '2023-11-22'),
(82, 28, 6, 88, '2023-11-15'),
(83, 28, 6, 92, '2023-11-18'),
(84, 28, 6, 97, '2023-11-22'),
(85, 29, 6, 56, '2023-11-15'),
(86, 29, 6, 66, '2023-11-18'),
(87, 29, 6, 76, '2023-11-22'),
(88, 30, 6, 79, '2023-11-15'),
(89, 30, 6, 85, '2023-11-18'),
(90, 30, 6, 91, '2023-11-22'),
(91, 31, 7, 71, '2023-12-01'),
(92, 31, 7, 81, '2023-12-05'),
(93, 31, 7, 91, '2023-12-10'),
(94, 32, 7, 61, '2023-12-02'),
(95, 32, 7, 71, '2023-12-06'),
(96, 32, 7, 81, '2023-12-11'),
(97, 33, 7, 86, '2023-12-01'),
(98, 33, 7, 91, '2023-12-05'),
(99, 33, 7, 96, '2023-12-10'),
(100, 34, 7, 54, '2023-12-03'),
(101, 34, 7, 64, '2023-12-07'),
(102, 34, 7, 74, '2023-12-12'),
(103, 35, 7, 77, '2023-12-04'),
(104, 35, 7, 82, '2023-12-08'),
(105, 35, 7, 88, '2023-12-13'),
(106, 36, 8, 72, '2024-01-05'),
(107, 36, 8, 82, '2024-01-08'),
(108, 36, 8, 92, '2024-01-12'),
(109, 37, 8, 63, '2024-01-05'),
(110, 37, 8, 73, '2024-01-08'),
(111, 37, 8, 83, '2024-01-12'),
(112, 38, 8, 93, '2024-01-05'),
(113, 38, 8, 97, '2024-01-08'),
(114, 38, 8, 100, '2024-01-12'),
(115, 39, 8, 51, '2024-01-05'),
(116, 39, 8, 61, '2024-01-08'),
(117, 39, 8, 71, '2024-01-12'),
(118, 40, 8, 76, '2024-01-05'),
(119, 40, 8, 81, '2024-01-08'),
(120, 40, 8, 87, '2024-01-12'),
(121, 41, 9, 74, '2024-02-01'),
(122, 41, 9, 84, '2024-02-05'),
(123, 41, 9, 94, '2024-02-10'),
(124, 42, 9, 67, '2024-02-02'),
(125, 42, 9, 77, '2024-02-06'),
(126, 42, 9, 87, '2024-02-11'),
(127, 43, 9, 82, '2024-02-01'),
(128, 43, 9, 89, '2024-02-05'),
(129, 43, 9, 96, '2024-02-10'),
(130, 44, 9, 53, '2024-02-03'),
(131, 44, 9, 63, '2024-02-07'),
(132, 44, 9, 73, '2024-02-12'),
(133, 45, 9, 71, '2024-02-04'),
(134, 45, 9, 79, '2024-02-08'),
(135, 45, 9, 85, '2024-02-13'),
(136, 46, 10, 75, '2024-03-01'),
(137, 46, 10, 80, '2024-03-05'),
(138, 46, 10, 85, '2024-03-10'),
(139, 47, 10, 60, '2024-03-02'),
(140, 47, 10, 70, '2024-03-06'),
(141, 47, 10, 80, '2024-03-11'),
(142, 48, 10, 90, '2024-03-01'),
(143, 48, 10, 95, '2024-03-05'),
(144, 48, 10, 100, '2024-03-10'),
(145, 49, 10, 50, '2024-03-03'),
(146, 49, 10, 60, '2024-03-07'),
(147, 49, 10, 70, '2024-03-12'),
(148, 50, 10, 80, '2024-03-04'),
(149, 50, 10, 85, '2024-03-08'),
(150, 50, 10, 90, '2024-03-13');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `question_id` int(11) NOT NULL,
  `quiz_id` int(11) NOT NULL,
  `question_text` text DEFAULT NULL,
  `correct_answer` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `quiz_questions`
--

INSERT INTO `quiz_questions` (`question_id`, `quiz_id`, `question_text`, `correct_answer`) VALUES
(1, 1, 'What does SQL stand for?', 'Structured Query Language'),
(2, 1, 'Which key uniquely identifies a record?', 'Primary Key'),
(3, 1, 'What is a foreign key?', 'A key linking two tables'),
(4, 1, 'Which normal form eliminates partial dependency?', 'Second Normal Form (2NF)'),
(5, 1, 'What command retrieves data?', 'SELECT'),
(6, 1, 'What does ACID stand for?', 'Atomicity, Consistency, Isolation, Durability'),
(7, 1, 'Which join returns matching rows in both tables?', 'INNER JOIN'),
(8, 1, 'What is a relation in a database?', 'A Table'),
(9, 1, 'Which command deletes a table structure?', 'DROP'),
(10, 1, 'What is a NULL value?', 'Missing or undefined data'),
(11, 2, 'What is a correlated subquery?', 'A subquery dependent on the outer query'),
(12, 2, 'Which function creates a virtual table?', 'CREATE VIEW'),
(13, 2, 'What is the purpose of a Trigger?', 'To auto-execute code on data changes'),
(14, 2, 'Which keyword combines result sets without duplicates?', 'UNION'),
(15, 2, 'What does UNION ALL do?', 'Combines results including duplicates'),
(16, 2, 'What is a Stored Procedure?', 'Precompiled SQL code'),
(17, 2, 'Which index type stores data physically in order?', 'Clustered Index'),
(18, 2, 'What handles errors in SQL blocks?', 'TRY...CATCH'),
(19, 2, 'What is a CTE?', 'Common Table Expression'),
(20, 2, 'Which function assigns a rank to rows?', 'RANK()'),
(21, 3, 'What is the output of print(2 ** 3)?', '8'),
(22, 3, 'Which data type is immutable?', 'Tuple'),
(23, 3, 'How do you start a function in Python?', 'def'),
(24, 3, 'What is a dictionary?', 'Key-Value pairs'),
(25, 3, 'Which library is used for dataframes?', 'Pandas'),
(26, 3, 'How do you install a package?', 'pip install'),
(27, 3, 'What does \"len()\" do?', 'Returns length of an object'),
(28, 3, 'How do you comment in Python?', '# symbol'),
(29, 3, 'What is the boolean result of \"False or True\"?', 'True'),
(30, 3, 'Which method adds an item to a list?', '.append()'),
(31, 4, 'What does HTML stand for?', 'HyperText Markup Language'),
(32, 4, 'Which tag is used for the largest heading?', '<h1>'),
(33, 4, 'What does CSS do?', 'Styles the web page'),
(34, 4, 'Which JS keyword declares a constant?', 'const'),
(35, 4, 'What does React use to update the UI?', 'Virtual DOM'),
(36, 4, 'What is JSX?', 'JavaScript XML'),
(37, 4, 'Which HTTP method sends data to create a resource?', 'POST'),
(38, 4, 'What does Node.js allow?', 'Running JS server-side'),
(39, 4, 'What format does MongoDB use?', 'BSON/JSON'),
(40, 4, 'Which hook manages state in React?', 'useState'),
(41, 5, 'What is the time complexity of binary search?', 'O(log n)'),
(42, 5, 'Which structure uses LIFO?', 'Stack'),
(43, 5, 'Which structure uses FIFO?', 'Queue'),
(44, 5, 'What is the worst case for Bubble Sort?', 'O(n^2)'),
(45, 5, 'How are linked list nodes connected?', 'Pointers'),
(46, 5, 'What is a collision in Hash Tables?', 'Two keys hashing to the same index'),
(47, 5, 'What is a leaf node?', 'A node with no children'),
(48, 5, 'Which algorithm finds the shortest path?', 'Dijkstra'),
(49, 5, 'What is recursion?', 'A function calling itself'),
(50, 5, 'What is an array?', 'A collection of items at contiguous memory locations'),
(51, 6, 'What is the core of the OS called?', 'Kernel'),
(52, 6, 'What is a deadlock?', 'Processes waiting on each other indefinitely'),
(53, 6, 'What is the ready state?', 'Process waiting for CPU'),
(54, 6, 'What is context switching?', 'Storing and restoring CPU state'),
(55, 6, 'What is paging?', 'Memory management scheme'),
(56, 6, 'Which scheduling algorithm is preemptive?', 'Round Robin'),
(57, 6, 'What is virtual memory?', 'Using disk space as RAM'),
(58, 6, 'What is a thread?', 'Lightweight process'),
(59, 6, 'What is a semaphore?', 'Signaling mechanism for synchronization'),
(60, 6, 'What is a system call?', 'Interface between user app and kernel'),
(61, 7, 'What layer is IP in the OSI model?', 'Network Layer (Layer 3)'),
(62, 7, 'What does VPN stand for?', 'Virtual Private Network'),
(63, 7, 'Which protocol is secure: HTTP or HTTPS?', 'HTTPS'),
(64, 7, 'What is a firewall?', 'Network security system monitoring traffic'),
(65, 7, 'What is Phishing?', 'Fraudulent attempt to get sensitive info'),
(66, 7, 'What does SSH stand for?', 'Secure Shell'),
(67, 7, 'What is a DDoS attack?', 'Distributed Denial of Service'),
(68, 7, 'What is a Man-in-the-Middle attack?', 'Intercepting communication'),
(69, 7, 'What is encryption?', 'Encoding data to prevent unauthorized access'),
(70, 7, 'Which port is standard for HTTPS?', '443'),
(71, 8, 'What is Supervised Learning?', 'Training with labeled data'),
(72, 8, 'What is a regression problem?', 'Predicting continuous values'),
(73, 8, 'What is a classification problem?', 'Predicting discrete labels'),
(74, 8, 'What is overfitting?', 'Model learning noise instead of pattern'),
(75, 8, 'What does ANN stand for?', 'Artificial Neural Network'),
(76, 8, 'What is a training set?', 'Data used to build the model'),
(77, 8, 'What is the learning rate?', 'Step size at each iteration'),
(78, 8, 'What is a feature?', 'Input variable'),
(79, 8, 'What is clustering?', 'Grouping similar data points'),
(80, 8, 'What library is popular for ML in Python?', 'Scikit-Learn'),
(81, 9, 'What is the CIA triad?', 'Confidentiality, Integrity, Availability'),
(82, 9, 'What is SQL Injection?', 'Malicious SQL code insertion'),
(83, 9, 'What is Ransomware?', 'Malware that demands payment'),
(84, 9, 'What is 2FA?', 'Two-Factor Authentication'),
(85, 9, 'What is a white hat hacker?', 'Ethical hacker'),
(86, 9, 'What is social engineering?', 'Manipulating people into divulging info'),
(87, 9, 'What is a zero-day exploit?', 'Attack on unknown vulnerability'),
(88, 9, 'What is a botnet?', 'Network of infected computers'),
(89, 9, 'What is penetration testing?', 'Simulated cyber attack'),
(90, 9, 'What does GDPR protect?', 'Data privacy'),
(91, 10, 'What is IaaS?', 'Infrastructure as a Service'),
(92, 10, 'What is AWS EC2?', 'Virtual servers'),
(93, 10, 'What is S3 used for?', 'Object Storage'),
(94, 10, 'What is scalability?', 'Ability to handle growing load'),
(95, 10, 'What is a Region in AWS?', 'Physical geographic location'),
(96, 10, 'What is SaaS?', 'Software as a Service'),
(97, 10, 'What is a hypervisor?', 'Software creating virtual machines'),
(98, 10, 'What is Serverless computing?', 'Running code without managing servers'),
(99, 10, 'What is the \"cloud\"?', 'Servers accessed over the internet'),
(100, 10, 'What is Elasticity?', 'Automatic resource resizing');

-- --------------------------------------------------------

--
-- Table structure for table `student_progress`
--

CREATE TABLE `student_progress` (
  `progress_id` int(11) NOT NULL,
  `learner_id` int(11) NOT NULL,
  `module_id` int(11) NOT NULL,
  `status` enum('completed','in-progress','not-started') DEFAULT NULL,
  `completion_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_progress`
--

INSERT INTO `student_progress` (`progress_id`, `learner_id`, `module_id`, `status`, `completion_date`) VALUES
(1, 1, 1, 'completed', '2023-09-01'),
(2, 2, 1, 'completed', '2025-12-12'),
(3, 3, 1, 'completed', '2023-09-02'),
(4, 4, 1, 'not-started', NULL),
(5, 5, 1, 'completed', '2023-09-03'),
(6, 6, 11, 'completed', '2023-10-01'),
(7, 7, 11, 'in-progress', NULL),
(8, 8, 11, 'completed', '2023-10-02'),
(9, 9, 11, 'not-started', NULL),
(10, 10, 11, 'completed', '2023-10-03'),
(11, 11, 21, 'completed', '2023-11-01'),
(12, 12, 21, 'completed', '2025-12-13'),
(13, 13, 21, 'completed', '2023-11-02'),
(14, 14, 21, 'not-started', NULL),
(15, 15, 21, 'completed', '2023-11-03'),
(16, 16, 31, 'completed', '2023-09-15'),
(17, 17, 31, 'in-progress', NULL),
(18, 18, 31, 'completed', '2023-09-16'),
(19, 19, 31, 'not-started', NULL),
(20, 20, 31, 'completed', '2023-09-17'),
(21, 21, 41, 'completed', '2023-10-15'),
(22, 22, 41, 'in-progress', NULL),
(23, 23, 41, 'completed', '2023-10-16'),
(24, 24, 41, 'not-started', NULL),
(25, 25, 41, 'completed', '2023-10-17'),
(26, 26, 51, 'completed', '2023-11-15'),
(27, 27, 51, 'in-progress', NULL),
(28, 28, 51, 'completed', '2023-11-16'),
(29, 29, 51, 'not-started', NULL),
(30, 30, 51, 'completed', '2023-11-17'),
(31, 31, 61, 'completed', '2023-12-01'),
(32, 32, 61, 'in-progress', NULL),
(33, 33, 61, 'completed', '2023-12-02'),
(34, 34, 61, 'not-started', NULL),
(35, 35, 61, 'completed', '2023-12-03'),
(36, 36, 71, 'completed', '2024-01-05'),
(37, 37, 71, 'in-progress', NULL),
(38, 38, 71, 'completed', '2024-01-06'),
(39, 39, 71, 'not-started', NULL),
(40, 40, 71, 'completed', '2024-01-07'),
(41, 41, 81, 'completed', '2024-02-01'),
(42, 42, 81, 'in-progress', NULL),
(43, 43, 81, 'completed', '2024-02-02'),
(44, 44, 81, 'not-started', NULL),
(45, 45, 81, 'completed', '2024-02-03'),
(46, 46, 91, 'completed', '2024-03-01'),
(47, 47, 91, 'in-progress', NULL),
(48, 48, 91, 'completed', '2024-03-02'),
(49, 49, 91, 'not-started', NULL),
(50, 50, 91, 'completed', '2024-03-03');

--
-- Triggers `student_progress`
--
DELIMITER $$
CREATE TRIGGER `trg_SetCompletionDate` BEFORE UPDATE ON `student_progress` FOR EACH ROW BEGIN
    -- If status changes to 'completed', set the date to NOW
    IF NEW.status = 'completed' AND OLD.status != 'completed' THEN
        SET NEW.completion_date = CURRENT_DATE();
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('learner','instructor') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `email`, `password`, `role`) VALUES
(1, 'james.smith@edu.com', 'pass123', 'learner'),
(2, 'olivia.johnson@edu.com', 'pass123', 'learner'),
(3, 'liam.williams@edu.com', 'pass123', 'learner'),
(4, 'emma.brown@edu.com', 'pass123', 'learner'),
(5, 'noah.jones@edu.com', 'pass123', 'learner'),
(6, 'ava.garcia@edu.com', 'pass123', 'learner'),
(7, 'william.miller@edu.com', 'pass123', 'learner'),
(8, 'sophia.davis@edu.com', 'pass123', 'learner'),
(9, 'elijah.rodriguez@edu.com', 'pass123', 'learner'),
(10, 'isabella.martinez@edu.com', 'pass123', 'learner'),
(11, 'lucas.hernandez@edu.com', 'pass123', 'learner'),
(12, 'mia.lopez@edu.com', 'pass123', 'learner'),
(13, 'benjamin.gonzalez@edu.com', 'pass123', 'learner'),
(14, 'charlotte.wilson@edu.com', 'pass123', 'learner'),
(15, 'henry.anderson@edu.com', 'pass123', 'learner'),
(16, 'amelia.thomas@edu.com', 'pass123', 'learner'),
(17, 'alexander.taylor@edu.com', 'pass123', 'learner'),
(18, 'harper.moore@edu.com', 'pass123', 'learner'),
(19, 'sebastian.jackson@edu.com', 'pass123', 'learner'),
(20, 'evelyn.martin@edu.com', 'pass123', 'learner'),
(21, 'jack.lee@edu.com', 'pass123', 'learner'),
(22, 'abigail.perez@edu.com', 'pass123', 'learner'),
(23, 'owen.thompson@edu.com', 'pass123', 'learner'),
(24, 'emily.white@edu.com', 'pass123', 'learner'),
(25, 'theodore.harris@edu.com', 'pass123', 'learner'),
(26, 'ella.sanchez@edu.com', 'pass123', 'learner'),
(27, 'wyatt.clark@edu.com', 'pass123', 'learner'),
(28, 'scarlett.ramirez@edu.com', 'pass123', 'learner'),
(29, 'jayden.lewis@edu.com', 'pass123', 'learner'),
(30, 'grace.robinson@edu.com', 'pass123', 'learner'),
(31, 'dylan.walker@edu.com', 'pass123', 'learner'),
(32, 'chloe.young@edu.com', 'pass123', 'learner'),
(33, 'grayson.allen@edu.com', 'pass123', 'learner'),
(34, 'victoria.king@edu.com', 'pass123', 'learner'),
(35, 'levi.wright@edu.com', 'pass123', 'learner'),
(36, 'riley.scott@edu.com', 'pass123', 'learner'),
(37, 'isaac.torres@edu.com', 'pass123', 'learner'),
(38, 'aria.nguyen@edu.com', 'pass123', 'learner'),
(39, 'gabriel.hill@edu.com', 'pass123', 'learner'),
(40, 'zoey.flores@edu.com', 'pass123', 'learner'),
(41, 'julian.green@edu.com', 'pass123', 'learner'),
(42, 'penelope.adams@edu.com', 'pass123', 'learner'),
(43, 'mateo.nelson@edu.com', 'pass123', 'learner'),
(44, 'lila.baker@edu.com', 'pass123', 'learner'),
(45, 'anthony.hall@edu.com', 'pass123', 'learner'),
(46, 'layla.rivera@edu.com', 'pass123', 'learner'),
(47, 'jaxon.campbell@edu.com', 'pass123', 'learner'),
(48, 'nora.mitchell@edu.com', 'pass123', 'learner'),
(49, 'lincoln.carter@edu.com', 'pass123', 'learner'),
(50, 'hazel.roberts@edu.com', 'pass123', 'learner'),
(51, 'robert.turner@edu.com', 'pass123', 'instructor'),
(52, 'jennifer.phillips@edu.com', 'pass123', 'instructor'),
(53, 'michael.campbell@edu.com', 'pass123', 'instructor'),
(54, 'linda.parker@edu.com', 'pass123', 'instructor'),
(55, 'david.evans@edu.com', 'pass123', 'instructor'),
(56, 'elizabeth.edwards@edu.com', 'pass123', 'instructor'),
(57, 'richard.collins@edu.com', 'pass123', 'instructor'),
(58, 'barbara.stewart@edu.com', 'pass123', 'instructor'),
(59, 'joseph.sanchez@edu.com', 'pass123', 'instructor'),
(60, 'susan.morris@edu.com', 'pass123', 'instructor'),
(61, 'thomas.rogers@edu.com', 'pass123', 'instructor'),
(62, 'jessica.reed@edu.com', 'pass123', 'instructor'),
(63, 'charles.cook@edu.com', 'pass123', 'instructor'),
(64, 'sarah.morgan@edu.com', 'pass123', 'instructor'),
(65, 'christopher.bell@edu.com', 'pass123', 'instructor'),
(66, 'karen.murphy@edu.com', 'pass123', 'instructor'),
(67, 'daniel.bailey@edu.com', 'pass123', 'instructor'),
(68, 'nancy.rivera@edu.com', 'pass123', 'instructor'),
(69, 'matthew.cooper@edu.com', 'pass123', 'instructor'),
(70, 'lisa.richardson@edu.com', 'pass123', 'instructor'),
(71, 'anthony.cox@edu.com', 'pass123', 'instructor'),
(72, 'betty.howard@edu.com', 'pass123', 'instructor'),
(73, 'mark.ward@edu.com', 'pass123', 'instructor'),
(74, 'margaret.torres@edu.com', 'pass123', 'instructor'),
(75, 'donald.peterson@edu.com', 'pass123', 'instructor'),
(76, 'sandra.gray@edu.com', 'pass123', 'instructor'),
(77, 'steven.ramirez@edu.com', 'pass123', 'instructor'),
(78, 'ashley.james@edu.com', 'pass123', 'instructor'),
(79, 'paul.watson@edu.com', 'pass123', 'instructor'),
(80, 'kimberly.brooks@edu.com', 'pass123', 'instructor'),
(81, 'andrew.kelly@edu.com', 'pass123', 'instructor'),
(82, 'donna.sanders@edu.com', 'pass123', 'instructor'),
(83, 'joshua.price@edu.com', 'pass123', 'instructor'),
(84, 'michelle.bennett@edu.com', 'pass123', 'instructor'),
(85, 'kenneth.wood@edu.com', 'pass123', 'instructor'),
(86, 'carol.barnes@edu.com', 'pass123', 'instructor'),
(87, 'kevin.ross@edu.com', 'pass123', 'instructor'),
(88, 'amanda.henderson@edu.com', 'pass123', 'instructor'),
(89, 'brian.coleman@edu.com', 'pass123', 'instructor'),
(90, 'melissa.jenkins@edu.com', 'pass123', 'instructor'),
(91, 'george.perry@edu.com', 'pass123', 'instructor'),
(92, 'deborah.powell@edu.com', 'pass123', 'instructor'),
(93, 'timothy.long@edu.com', 'pass123', 'instructor'),
(94, 'stephanie.patterson@edu.com', 'pass123', 'instructor'),
(95, 'jason.hughes@edu.com', 'pass123', 'instructor'),
(96, 'rebecca.flores@edu.com', 'pass123', 'instructor'),
(97, 'jeffrey.washington@edu.com', 'pass123', 'instructor'),
(98, 'laura.butler@edu.com', 'pass123', 'instructor'),
(99, 'ryan.simmons@edu.com', 'pass123', 'instructor'),
(100, 'cynthia.foster@edu.com', 'pass123', 'instructor');

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_coursecompletion`
-- (See below for the actual view)
--
CREATE TABLE `view_coursecompletion` (
`course_name` varchar(150)
,`Total_Modules` bigint(21)
,`Completed_Modules` decimal(22,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_learnerperformance`
-- (See below for the actual view)
--
CREATE TABLE `view_learnerperformance` (
`learner_id` int(11)
,`Full_Name` varchar(201)
,`course_name` varchar(150)
,`Quizzes_Taken` bigint(21)
,`Average_Score` decimal(14,4)
);

-- --------------------------------------------------------

--
-- Structure for view `view_coursecompletion`
--
DROP TABLE IF EXISTS `view_coursecompletion`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_coursecompletion`  AS SELECT `c`.`course_name` AS `course_name`, count(`sp`.`progress_id`) AS `Total_Modules`, sum(case when `sp`.`status` = 'completed' then 1 else 0 end) AS `Completed_Modules` FROM ((`student_progress` `sp` join `modules` `m` on(`sp`.`module_id` = `m`.`module_id`)) join `courses` `c` on(`m`.`course_id` = `c`.`course_id`)) GROUP BY `c`.`course_id` ;

-- --------------------------------------------------------

--
-- Structure for view `view_learnerperformance`
--
DROP TABLE IF EXISTS `view_learnerperformance`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_learnerperformance`  AS SELECT `l`.`learner_id` AS `learner_id`, concat(`l`.`first_name`,' ',`l`.`last_name`) AS `Full_Name`, `c`.`course_name` AS `course_name`, count(`qa`.`attempt_id`) AS `Quizzes_Taken`, avg(`qa`.`score`) AS `Average_Score` FROM (((`learners` `l` join `enrollment` `e` on(`l`.`learner_id` = `e`.`learner_id`)) join `courses` `c` on(`e`.`course_id` = `c`.`course_id`)) left join `quiz_attempts` `qa` on(`l`.`learner_id` = `qa`.`learner_id`)) GROUP BY `l`.`learner_id`, `c`.`course_id` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `coding_activities`
--
ALTER TABLE `coding_activities`
  ADD PRIMARY KEY (`activity_id`),
  ADD KEY `module_id` (`module_id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`);

--
-- Indexes for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD PRIMARY KEY (`enrollment_id`),
  ADD KEY `learner_id` (`learner_id`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `instructor_id` (`instructor_id`);

--
-- Indexes for table `instructors`
--
ALTER TABLE `instructors`
  ADD PRIMARY KEY (`instructor_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `learners`
--
ALTER TABLE `learners`
  ADD PRIMARY KEY (`learner_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`module_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`quiz_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`attempt_id`),
  ADD KEY `learner_id` (`learner_id`),
  ADD KEY `quiz_id` (`quiz_id`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`question_id`),
  ADD KEY `quiz_id` (`quiz_id`);

--
-- Indexes for table `student_progress`
--
ALTER TABLE `student_progress`
  ADD PRIMARY KEY (`progress_id`),
  ADD KEY `learner_id` (`learner_id`),
  ADD KEY `module_id` (`module_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `coding_activities`
--
ALTER TABLE `coding_activities`
  MODIFY `activity_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `enrollment`
--
ALTER TABLE `enrollment`
  MODIFY `enrollment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `instructors`
--
ALTER TABLE `instructors`
  MODIFY `instructor_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `learners`
--
ALTER TABLE `learners`
  MODIFY `learner_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `modules`
--
ALTER TABLE `modules`
  MODIFY `module_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `quiz_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  MODIFY `attempt_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `question_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `student_progress`
--
ALTER TABLE `student_progress`
  MODIFY `progress_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1007;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `coding_activities`
--
ALTER TABLE `coding_activities`
  ADD CONSTRAINT `coding_activities_ibfk_1` FOREIGN KEY (`module_id`) REFERENCES `modules` (`module_id`);

--
-- Constraints for table `enrollment`
--
ALTER TABLE `enrollment`
  ADD CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`learner_id`) REFERENCES `learners` (`learner_id`),
  ADD CONSTRAINT `enrollment_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  ADD CONSTRAINT `enrollment_ibfk_3` FOREIGN KEY (`instructor_id`) REFERENCES `instructors` (`instructor_id`);

--
-- Constraints for table `instructors`
--
ALTER TABLE `instructors`
  ADD CONSTRAINT `instructors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `learners`
--
ALTER TABLE `learners`
  ADD CONSTRAINT `learners_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `modules`
--
ALTER TABLE `modules`
  ADD CONSTRAINT `modules_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`);

--
-- Constraints for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `quizzes_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`);

--
-- Constraints for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `quiz_attempts_ibfk_1` FOREIGN KEY (`learner_id`) REFERENCES `learners` (`learner_id`),
  ADD CONSTRAINT `quiz_attempts_ibfk_2` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`quiz_id`);

--
-- Constraints for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `quiz_questions_ibfk_1` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`quiz_id`);

--
-- Constraints for table `student_progress`
--
ALTER TABLE `student_progress`
  ADD CONSTRAINT `student_progress_ibfk_1` FOREIGN KEY (`learner_id`) REFERENCES `learners` (`learner_id`),
  ADD CONSTRAINT `student_progress_ibfk_2` FOREIGN KEY (`module_id`) REFERENCES `modules` (`module_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
