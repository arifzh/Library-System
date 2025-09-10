-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 16, 2025 at 05:35 PM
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
-- Database: `library_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookhistory`
--

CREATE TABLE `bookhistory` (
  `HistoryID` int(11) NOT NULL,
  `BookID` int(11) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `BorrowDate` date DEFAULT NULL,
  `ReturnDate` date DEFAULT NULL,
  `BookCondition` varchar(255) NOT NULL,
  `FinePaid` decimal(10,2) DEFAULT 0.00,
  `DateReturned` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookhistory`
--

INSERT INTO `bookhistory` (`HistoryID`, `BookID`, `UserID`, `BorrowDate`, `ReturnDate`, `BookCondition`, `FinePaid`, `DateReturned`) VALUES
(1, 1, 5, '2025-01-14', '2025-06-14', 'Good', 0.00, '2025-06-14 11:21:56'),
(2, 2, 5, '2025-01-14', '2025-06-14', 'Good', 0.00, '2025-06-14 11:21:56'),
(3, 1, 5, '2025-01-14', '2025-06-14', 'Good', 0.00, '2025-06-14 11:21:56'),
(4, 7, 5, '2025-06-14', '2025-06-14', 'Damaged', 0.00, '2025-06-14 11:27:50'),
(5, 9, 5, '2025-06-14', '2025-06-14', 'Damaged', 0.00, '2025-06-14 11:34:02'),
(6, 6, 5, '2025-06-14', '2025-06-14', 'Damaged', 0.00, '2025-06-14 11:35:11'),
(7, 5, 5, '2025-06-14', '2025-06-14', 'Damaged', 0.00, '2025-06-14 11:38:31'),
(8, 9, 5, '2025-06-14', '2025-06-14', 'Good', 0.00, '2025-06-14 11:39:43'),
(9, 7, 5, '2025-06-14', '2025-06-28', 'Damaged', 0.00, '2025-06-14 11:42:45'),
(11, 5, 4, '2025-06-14', '2025-06-17', 'Good', 0.00, '2025-06-14 11:45:16'),
(12, 6, 4, '2025-06-14', '2025-06-30', 'Damaged', 0.00, '2025-06-14 11:48:44'),
(13, 9, 5, '2025-06-14', '2025-06-25', 'Lost', 0.00, '2025-06-14 11:55:52'),
(14, 7, 7, '2025-06-15', '2025-06-20', 'Good', 0.00, '2025-06-15 13:56:56'),
(15, 72, 5, '2025-06-15', '2025-06-25', 'Good', 0.00, '2025-06-15 15:33:23'),
(16, 49, 5, '2025-06-15', '2025-06-25', 'Good', 0.00, '2025-06-15 15:33:34'),
(17, 44, 4, '2025-06-15', '2025-06-20', 'Good', 0.00, '2025-06-15 15:59:38'),
(18, 71, 4, '2025-06-16', '2025-06-30', 'Good', 0.00, '2025-06-16 04:35:59'),
(19, 45, 4, '2025-06-16', '2025-06-30', 'Good', 0.00, '2025-06-16 04:37:26'),
(20, 19, 4, '2025-06-16', '2025-06-30', 'Good', 0.00, '2025-06-16 05:53:44'),
(21, 47, 9, '2025-06-16', '2025-07-04', 'Good', 0.00, '2025-06-16 06:01:40'),
(22, 58, 9, '2025-06-16', '2025-07-04', 'Good', 0.00, '2025-06-16 06:01:59'),
(23, 46, 9, '2025-06-16', '2025-07-04', 'Good', 0.00, '2025-06-16 06:02:09'),
(24, 22, 9, '2025-06-16', '2025-07-12', 'Good', 0.00, '2025-06-16 06:25:46'),
(25, 54, 9, '2025-06-10', '2025-06-14', 'Good', 2.00, '2025-06-16 14:25:36');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `BookID` int(11) NOT NULL,
  `Title` varchar(255) NOT NULL,
  `Author` varchar(100) DEFAULT NULL,
  `ISBN` varchar(20) DEFAULT NULL,
  `Publisher` varchar(100) DEFAULT NULL,
  `PublicationDate` date DEFAULT NULL,
  `Description` text DEFAULT NULL,
  `Quantity` int(11) DEFAULT 0,
  `Genre` varchar(50) DEFAULT NULL,
  `AmountBorrowed` int(11) DEFAULT 0,
  `Image` varchar(255) DEFAULT NULL,
  `ShelfLocation` varchar(50) DEFAULT NULL,
  `IsActive` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`BookID`, `Title`, `Author`, `ISBN`, `Publisher`, `PublicationDate`, `Description`, `Quantity`, `Genre`, `AmountBorrowed`, `Image`, `ShelfLocation`, `IsActive`) VALUES
(1, 'Atomic Habits', 'James Clear', '9780735211292', 'Avery / Penguin Random House', '2018-12-10', NULL, 7, 'Self-help', -1, NULL, 'Books', 0),
(2, 'Ikigai: The Japanese Secret to a Long and Happy Life', 'Hector Gracia and Francasc Miralles', '9780143130727', 'Penguin Life', '2017-08-29', NULL, 3, 'Science Fiction', -1, NULL, 'Books', 0),
(3, 'test', 'test', 'test', 'test', '2025-01-14', NULL, 2, 'Horror', 0, NULL, 'test', 0),
(4, 'The Alchemist', 'Paulo Coelho', '9780061122415', 'HarperOne', '2006-05-01', 'A mystical story about following one\'s dream.', 5, 'Fantasy', 0, 'alchemist.jpg', 'A1', 1),
(5, 'Becoming', 'Michelle Obama', '9781524763138', 'Crown Publishing Group', '2018-11-13', 'An intimate, powerful memoir by the former First Lady of the United States.', 5, 'Autobiography', 3, 'becoming.jpg', 'B2', 1),
(6, 'The Book Thief', 'Markus Zusak', '9780375842207', 'Knopf Books for Young Readers', '2007-03-14', 'A story set in Nazi Germany narrated by Death itself.', 4, 'Historical Fiction', 3, 'book_thief.jpg', 'C3', 1),
(7, 'Harry Potter and the Sorcerer\'s Stone', 'J.K. Rowling', '9780590353427', 'Scholastic', '1997-09-01', 'The first book in the magical Harry Potter series.', 6, 'Fantasy', 4, 'harry_potter1.jpg', 'A2', 1),
(8, 'Long Walk to Freedom', 'Nelson Mandela', '9780316548182', 'Little, Brown and Company', '1994-01-01', 'Autobiography of Nelson Mandela, chronicling his life and struggles.', 2, 'Autobiography', 0, 'mandela.jpg', 'B4', 1),
(9, 'All the Light We Cannot See', 'Anthony Doerr', '9781476746586', 'Scribner', '2014-05-06', 'A blind French girl and a German boy whose paths collide in occupied France during WWII.', 3, 'Historical Fiction', 3, 'light_cannot_see.jpg', 'C6', 1),
(10, 'The Night Circus', 'Erin Morgenstern', '9780385534635', 'Doubleday', '2011-09-13', 'The Night Circus is a fantastical story set around a magical circus that only operates at night. It follows two young illusionists, Celia and Marco, who are bound in a magical competition that will only end when one has surpassed the other. The circus itself is a creation of their powers, a place where dreams and reality blur, and the stakes of their rivalry grow increasingly high. The novel explores themes of love, rivalry, and the consequences of wielding power, all within the confines of a beautifully crafted, mysterious world.', 7, 'Fantasy', 0, 'nightcircus.jpg', 'A3', 1),
(13, 'Educated', 'Tara Westover', '9780399590504', 'Random House', '2018-02-20', 'Educated is a powerful memoir by Tara Westover that recounts her struggle to break free from a strict and abusive upbringing in rural Idaho. Born to survivalist parents who were suspicious of formal education, Westover was raised without traditional schooling and lacked birth certificates and medical care. Despite this, Tara eventually escapes her isolated world and seeks education, ultimately earning a PhD from the University of Cambridge. Her memoir highlights themes of resilience, the pursuit of knowledge, and the transformative power of education. It is a compelling narrative of overcoming adversity and finding one\'s own voice.', 4, 'Autobiography', 1, 'educated.jpg', 'B5', 1),
(14, 'The Name of the Wind', 'Patrick Rothfuss', '9780756404741', 'DAW Books', '2007-03-27', 'The Name of the Wind is the first book in The Kingkiller Chronicle series. The story follows Kvothe, a gifted young man who grows up to become a legendary figure. The novel begins with Kvothe telling his life story to a chronicler, recounting his childhood as an orphan, his time at a prestigious university, and the mysterious circumstances surrounding the death of his parents. The book weaves together magic, music, adventure, and mystery, offering readers a rich and immersive fantasy world filled with complex characters and intricate world-building.', 4, 'Fantasy', 0, 'nameofthewind.jpg', 'A4', 1),
(15, 'The Diary of a Young Girl', 'Anne Frank', '9780553296983', 'Bantam Books', '1993-01-01', 'The Diary of a Young Girl is the poignant and powerful account of Anne Frank\'s life, written while she was in hiding from the Nazis during World War II. Anne, a Jewish teenager, chronicles her experiences in hiding in the secret annex of a house in Amsterdam, with her family and others, from 1942 to 1944. The diary reveals her thoughts, fears, and dreams, providing a deeply human perspective on the horrors of war and the persecution of Jews. Anne’s writing is marked by a sense of hope and resilience, making her story a universal testament to the human spirit.', 4, 'Autobiography', 1, 'diary.jpg', 'B6', 1),
(16, 'The Nightingale', 'Kristin Hannah', '9780312577224', 'St. Martin\'s Press', '2015-02-03', 'The Nightingale tells the story of two French sisters, Vianne and Isabelle, who endure the hardships of World War II in Nazi-occupied France. Vianne is left behind to care for her daughter while her husband is at war, while Isabelle joins the French Resistance, risking her life to help save others. The novel explores themes of love, sacrifice, survival, and the courage to defy oppression. It portrays the often untold stories of women\'s contributions during wartime and paints a poignant picture of the human spirit\'s endurance in the face of unimaginable adversity.', 5, 'Historical Fiction', 0, 'nightingale.jpg', 'C7', 1),
(17, 'Harry Potter and the Chamber of Secrets', 'J.K. Rowling', '9780439064873', 'Scholastic', '1998-07-02', 'Harry Potter and the Chamber of Secrets is the second book in the Harry Potter series. After returning to Hogwarts for his second year, Harry discovers that a dangerous force has been unleashed within the school, and students are being mysteriously petrified. With the help of his friends, Ron Weasley and Hermione Granger, Harry uncovers the truth about the legendary Chamber of Secrets and confronts a terrifying creature that resides within it. The novel dives deeper into the wizarding world, revealing more about Harry\'s past and the dark forces that continue to threaten his world. With its blend of adventure, mystery, and magic, this book is a thrilling continuation of Harry’s journey.', 5, 'Fantasy', 0, 'chamber.jpg', 'A5', 1),
(18, 'The Help', 'Kathryn Stockett', '9780399155345', 'Amy Einhorn Books', '2009-02-10', 'Set in 1960s Mississippi, the book tells the story of three women—two black maids and a white journalist—who collaborate to write a book exposing racism and inequality.', 5, 'Historical Fiction', 0, 'thehelp.jpg', 'C12', 1),
(19, 'Educating Rita', 'Willy Russell', '9780140273942', 'Penguin Books', '1980-01-01', 'A touching story of Rita, a working-class hairdresser who returns to education, and her journey of self-discovery with the help of her tutor.', 5, 'Autobiography', 1, 'educatingrita.jpg', 'B10', 1),
(20, 'A Long Way Gone', 'Ishmael Beah', '9780374531263', 'Farrar, Straus and Giroux', '2007-02-13', 'The autobiography of Ishmael Beah, a child soldier who recounts his harrowing experiences in Sierra Leone during the civil war.', 5, 'Autobiography', 1, 'alongwaygone.jpg', 'B11', 1),
(21, 'The Shadow of the Wind', 'Carlos Ruiz Zafón', '9780143034902', 'Penguin Books', '2004-04-05', 'A haunting, gothic tale set in post-war Barcelona, following a young boy who discovers a forgotten book that leads to a world of intrigue and danger.', 5, 'Historical Fiction', 0, 'theshadowofthewind.jpg', 'C13', 1),
(22, 'The Catcher in the Rye', 'J.D. Salinger', '9780316769488', 'Little, Brown and Company', '1951-07-16', 'A classic novel about a disillusioned teenager, Holden Caulfield, as he navigates adolescence and his place in the world.', 4, 'Autobiography', 1, 'thecatcherintherye.jpg', 'B12', 1),
(23, 'The Hobbit', 'J.R.R. Tolkien', '9780547928227', 'Houghton Mifflin Harcourt', '1937-09-21', 'Bilbo Baggins, a hobbit, embarks on a quest with a group of dwarves to reclaim treasure guarded by the fearsome dragon Smaug.', 4, 'Fantasy', 1, 'thehobbit.jpg', 'A11', 1),
(24, 'The Night Watch', 'Sarah Waters', '9781594202078', 'Riverhead Books', '2006-05-02', 'A compelling novel set in WWII London, following the lives of four characters, each affected by the war in unexpected ways.', 5, 'Historical Fiction', 0, 'thenightwatch.jpg', 'C14', 1),
(25, 'The Four Agreements', 'Don Miguel Ruiz', '9781878424310', 'Amber-Allen Publishing', '1997-11-07', 'A guide to personal freedom, offering four principles to practice in order to create love and happiness in your life.', 4, 'Autobiography', 0, 'thefouragreements.jpg', 'B13', 1),
(41, 'The Great Gatsby', 'F. Scott Fitzgerald', '9780743273565', 'Scribner', '1925-04-10', 'A classic tale of the American Dream, following Jay Gatsby, a mysterious millionaire, and his obsession with Daisy Buchanan during the Jazz Age in New York.', 5, 'Historical Fiction', 0, 'thegreatgatsby.jpg', 'C15', 1),
(42, 'Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', '9780062316097', 'Harper', '2015-02-10', 'An exploration of the history of humankind, from the earliest days of Homo sapiens to modern society and how biology and history have shaped our world.', 4, 'Autobiography', 0, 'sapiens.jpg', 'B14', 1),
(43, 'Moby-Dick', 'Herman Melville', '9781851244422', 'Oxford University Press', '1851-10-18', 'The epic tale of Captain Ahab’s obsessive quest for the white whale, Moby-Dick, filled with philosophical exploration and deep symbolism.', 4, 'Historical Fiction', 0, 'mobydick.jpg', 'C16', 1),
(44, '1984', 'George Orwell', '9780451524935', 'Signet Classics', '1949-06-08', 'A dystopian novel set in a totalitarian society ruled by Big Brother, where surveillance and oppression are constant, and individuality is forbidden.', 6, 'Historical Fiction', 1, '1984.jpg', 'C17', 1),
(45, 'The Secret Garden', 'Frances Hodgson Burnett', '9781593081865', 'Barnes & Noble Classics', '1911-08-01', 'A children’s novel about a young, orphaned girl who transforms a neglected garden and her own life with the help of newfound friendships and inner strength.', 5, 'Fantasy', 1, 'thesecretgarden.jpg', 'A12', 1),
(46, 'The Grapes of Wrath', 'John Steinbeck', '9780143039433', 'Penguin Classics', '1939-04-14', 'A novel that follows the Joad family as they travel westward to California in search of a better life during the Great Depression and the Dust Bowl.', 4, 'Historical Fiction', 1, 'thegrapesofwrath.jpg', 'C18', 1),
(47, 'The Picture of Dorian Gray', 'Oscar Wilde', '9780141439570', 'Penguin Classics', '1890-06-01', 'A philosophical and gothic novel exploring vanity, moral corruption, and the consequences of living a life of indulgence, as experienced by the handsome Dorian Gray.', 5, 'Historical Fiction', 1, 'thepictureofdoriangray.jpg', 'C21', 1),
(48, 'Brida', 'Paulo Coelho', '9780061542158', 'HarperOne', '2008-09-23', 'The story of Brida, a young girl who embarks on a journey to understand her destiny and learn the secrets of the world through magical practices.', 4, 'Fantasy', 0, 'brida.jpg', 'A14', 1),
(49, 'The Kite Runner', 'Khaled Hosseini', '9781594631931', 'Riverhead Books', '2003-05-29', 'A powerful story about two childhood friends, their bond, and the turmoil caused by betrayal and redemption, set in Afghanistan during the 1970s and 1980s.', 5, 'Historical Fiction', 1, 'thekitrunner.jpg', 'C22', 1),
(50, 'The Underground Railroad', 'Colson Whitehead', '9780385542364', 'Doubleday', '2016-08-02', 'A Pulitzer Prize-winning novel about Cora, an enslaved woman who escapes via the Underground Railroad and journeys through a dangerous, surreal version of 19th-century America.', 6, 'Historical Fiction', 0, 'theundergroundrailroad.jpg', 'C23', 1),
(51, 'The Fault in Our Stars', 'John Green', '9780525478812', 'Dutton Books', '2012-01-10', 'A poignant love story between two teenagers, Hazel and Gus, who are coping with cancer, offering deep reflections on life, death, and the meaning of existence.', 5, 'Historical Fiction', 0, 'thefaultinourstars.jpg', 'C24', 1),
(52, 'The Wizard of Oz', 'L. Frank Baum', '9780486267655', 'Dover Publications', '1900-05-17', 'A timeless children’s story about Dorothy, a young girl who is transported to the magical land of Oz, where she teams up with a group of friends to defeat the Wicked Witch and find her way home.', 4, 'Fantasy', 0, 'thewizardofoz.jpg', 'A15', 1),
(53, 'The Chronicles of Narnia', 'C.S. Lewis', '9780066238500', 'HarperCollins', '2000-10-16', 'A series of seven high-fantasy novels set in the magical world of Narnia, where children embark on adventures and help Aslan, the lion, in the battle between good and evil.', 6, 'Fantasy', 0, 'chroniclesofnarnia.jpg', 'A16', 1),
(54, 'The Brothers Karamazov', 'Fyodor Dostoevsky', '9780374528379', 'Farrar, Straus and Giroux', '1880-11-01', 'A philosophical novel exploring themes of faith, doubt, free will, and morality, following the lives of the Karamazov brothers and their troubled relationships with their father.', 3, 'Historical Fiction', 1, 'thebrotherskaramazov.jpg', 'C25', 1),
(55, 'Harry Potter and the Prisoner of Azkaban', 'J.K. Rowling', '9780439136365', 'Scholastic', '1999-09-08', 'Harry Potter returns for his third year at Hogwarts, where he uncovers secrets about his past, including the true story behind the mysterious Sirius Black and the betrayal of his parents.', 6, 'Fantasy', 0, 'harrypotter3.jpg', 'A17', 1),
(56, 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', '9780439139601', 'Scholastic', '2000-07-08', 'Harry competes in the dangerous Triwizard Tournament, facing magical challenges and uncovering a plot that threatens the wizarding world, leading to the return of Lord Voldemort.', 6, 'Fantasy', 0, 'harrypotter4.jpg', 'A18', 1),
(57, 'Harry Potter and the Order of the Phoenix', 'J.K. Rowling', '9780439358071', 'Scholastic', '2003-06-21', 'Harry returns to Hogwarts for his fifth year, where he leads a secret student group to fight against the Ministry’s refusal to acknowledge the return of Lord Voldemort.', 5, 'Fantasy', 0, 'harrypotter5.jpg', 'A19', 1),
(58, 'Harry Potter and the Half-Blood Prince', 'J.K. Rowling', '9780439785969', 'Scholastic', '2005-07-16', 'As the wizarding world plunges into war, Harry learns about Lord Voldemort’s past through a mysterious book, and begins the crucial task of destroying the Dark Lord’s Horcruxes.', 6, 'Fantasy', 1, 'harrypotter6.jpg', 'A20', 1),
(59, 'Harry Potter and the Deathly Hallows', 'J.K. Rowling', '9780545139700', 'Scholastic', '2007-07-21', 'Harry, Ron, and Hermione embark on a quest to find and destroy Voldemort’s Horcruxes, leading to a final showdown with the Dark Lord and the ultimate battle for the wizarding world.', 6, 'Fantasy', 1, 'harrypotter7.jpg', 'A21', 1),
(61, 'To Kill a Mockingbird', 'Harper Lee', '9780061120084', 'HarperCollins', '1960-07-11', 'A young girl, Scout Finch, witnesses her father, Atticus Finch, defend an innocent black man accused of raping a white woman, revealing the deep racial prejudices of the time.', 5, 'Historical Fiction', 0, 'tokillamockingbird2.jpg', 'C28', 1),
(62, 'The Road', 'Cormac McCarthy', '9780307387899', 'Vintage', '2006-09-26', 'A father and his son struggle to survive in a post-apocalyptic world where all that remains of humanity are the desperate and violent.', 5, 'Historical Fiction', 0, 'theroad.jpg', 'C29', 1),
(63, 'The Hitchhiker’s Guide to the Galaxy', 'Douglas Adams', '9780345391803', 'Del Rey', '2001-10-12', 'An ordinary man embarks on an intergalactic adventure after the Earth is destroyed to make way for a space freeway, filled with quirky humor and absurdity.', 5, 'Fantasy', 0, 'hitchhikersguide.jpg', 'A23', 1),
(64, 'Brave New World', 'Aldous Huxley', '9780060850524', 'Harper Perennial', '2005-12-01', 'A chilling view of a future society where people are controlled by technology, focusing on individuality and the price of happiness.', 5, 'Historical Fiction', 0, 'bravenewworld.jpg', 'C31', 1),
(65, 'War and Peace', 'Leo Tolstoy', '9780140447934', 'Penguin Classics', '2007-09-23', 'A sweeping historical epic about the Napoleonic wars, following the lives of Russian aristocrats Pierre, Natasha, and Andrei as they navigate love, war, and fate.', 4, 'Historical Fiction', 1, 'warandpeace.jpg', 'C32', 1),
(66, 'The Shining', 'Stephen King', '9780307743657', 'Anchor', '2011-06-28', 'A psychological horror novel about Jack Torrance, a writer who takes a job as a winter caretaker at the isolated Overlook Hotel, where terrifying supernatural events begin to unfold.', 6, 'Fantasy', 0, 'theshining.jpg', 'A24', 1),
(67, 'Crime and Punishment', 'Fyodor Dostoevsky', '9780486454115', 'Dover Publications', '2007-03-01', 'A psychological novel exploring morality, guilt, and redemption, following the tormented journey of Rodion Raskolnikov, who commits a murder and grapples with the consequences.', 5, 'Historical Fiction', 0, 'crimeandpunishment.jpg', 'C33', 1),
(68, 'Frankenstein', 'Mary Shelley', '9780486282114', 'Dover Publications', '1994-06-01', 'A gothic horror novel about Victor Frankenstein, a scientist who creates a monster, and the tragic consequences of his pursuit of knowledge and power.', 5, 'Fantasy', 0, 'frankenstein.jpg', 'A25', 1),
(69, 'Anna Karenina', 'Leo Tolstoy', '9781853262715', 'Wordsworth Editions', '1993-01-01', 'A tragic love story between Anna Karenina and Count Vronsky, set in the Russian aristocracy, exploring themes of passion, betrayal, and social norms.', 4, 'Historical Fiction', 0, 'annakarenina.jpg', 'C35', 1),
(70, 'Dracula', 'Bram Stoker', '9780486421216', 'Dover Publications', '1996-01-01', 'A gothic horror classic about Count Dracula, a vampire who terrorizes England, and the efforts of a group of people to stop him.', 5, 'Fantasy', 1, 'dracula.jpg', 'A27', 1),
(71, 'Ulysses', 'James Joyce', '9780141182803', 'Penguin Classics', '2001-04-16', 'A modernist classic that follows Leopold Bloom and Stephen Dedalus through a single day in Dublin, blending stream-of-consciousness with philosophical musings.', 5, 'Historical Fiction', 1, 'ulysses.jpg', 'C37', 1),
(72, 'Wuthering Heights', 'Emily Brontë', '9780141439556', 'Penguin Classics', '2003-01-01', 'A passionate and destructive love story between Heathcliff and Catherine Earnshaw, set on the Yorkshire moors in this gothic novel.', 5, 'Historical Fiction', 1, 'wutheringheights.jpg', 'C38', 1),
(73, 'Xenogenesis', 'Octavia Butler', '9780446603765', 'Grand Central Publishing', '1987-01-01', 'A novel exploring themes of survival and genetic engineering, as humans form an uneasy alliance with an alien species to ensure their survival.', 4, 'Fantasy', 0, 'xenogenesis.jpg', 'A29', 1),
(74, 'Zorba the Greek', 'Nikos Kazantzakis', '9780679760474', 'Vintage', '2002-10-01', 'A young intellectual befriends Zorba, a passionate and free-spirited man, as they embark on an adventure to understand life, freedom, and love in Crete.', 5, 'Historical Fiction', 0, 'zorbathegreek.jpg', 'C39', 1),
(75, 'A Song of Ice and Fire: A Game of Thrones', 'George R.R. Martin', '9780553103540', 'Bantam Books', '1996-08-06', 'The first book in the epic fantasy series that follows the complex political and familial dynamics in the Seven Kingdoms of Westeros, filled with intrigue, magic, and betrayal.', 3, 'Fantasy', 1, 'gameofthrones.jpg', 'A30', 1);

-- --------------------------------------------------------

--
-- Table structure for table `borrowedbooks`
--

CREATE TABLE `borrowedbooks` (
  `BorrowID` int(11) NOT NULL,
  `BookID` int(11) DEFAULT NULL,
  `UserID` int(11) DEFAULT NULL,
  `BorrowDate` date DEFAULT NULL,
  `ReturnDate` date DEFAULT NULL,
  `IsLate` tinyint(1) DEFAULT 0,
  `Fine` decimal(10,2) DEFAULT 0.00,
  `Status` varchar(20) DEFAULT 'Borrowed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `borrowedbooks`
--

INSERT INTO `borrowedbooks` (`BorrowID`, `BookID`, `UserID`, `BorrowDate`, `ReturnDate`, `IsLate`, `Fine`, `Status`) VALUES
(5, 7, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(6, 7, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(7, 5, 7, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(8, 6, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(9, 9, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(10, 6, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(11, 5, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(12, 9, 5, '2025-06-14', '2025-06-14', 0, 0.00, 'Returned'),
(13, 7, 5, '2025-06-14', '2025-06-28', 0, 0.00, 'Returned'),
(14, 5, 4, '2025-06-14', '2025-06-17', 0, 0.00, 'Returned'),
(15, 6, 4, '2025-06-14', '2025-06-30', 0, 0.00, 'Returned'),
(16, 9, 5, '2025-06-14', '2025-06-25', 0, 0.00, 'Returned'),
(17, 7, 7, '2025-06-15', '2025-06-20', 0, 0.00, 'Returned'),
(18, 72, 5, '2025-06-15', '2025-06-25', 0, 0.00, 'Returned'),
(19, 49, 5, '2025-06-15', '2025-06-25', 0, 0.00, 'Returned'),
(20, 44, 4, '2025-06-15', '2025-06-20', 0, 0.00, 'Returned'),
(21, 19, 4, '2025-06-16', '2025-06-30', 0, 0.00, 'Returned'),
(22, 23, 4, '2025-06-16', '2025-06-30', 0, 0.00, 'Borrowed'),
(23, 71, 4, '2025-06-16', '2025-06-30', 0, 0.00, 'Returned'),
(24, 45, 4, '2025-06-16', '2025-06-30', 0, 0.00, 'Returned'),
(25, 47, 9, '2025-06-16', '2025-07-04', 0, 0.00, 'Returned'),
(26, 58, 9, '2025-06-16', '2025-07-04', 0, 0.00, 'Returned'),
(27, 46, 9, '2025-06-16', '2025-07-04', 0, 0.00, 'Returned'),
(28, 54, 9, '2025-06-10', '2025-06-14', 1, 2.00, 'Returned'),
(29, 22, 9, '2025-06-16', '2025-07-12', 0, 0.00, 'Returned'),
(30, 70, 9, '2025-06-16', '2025-06-30', 0, 0.00, 'Borrowed'),
(31, 13, 9, '2025-06-16', '2025-06-30', 0, 0.00, 'Borrowed'),
(32, 65, 9, '2025-06-01', '2025-06-10', 0, 0.00, 'Borrowed');

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `CartID` int(11) NOT NULL,
  `UserID` int(11) DEFAULT NULL,
  `BookID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `UserID` int(11) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Role` varchar(20) NOT NULL,
  `ICNumber` varchar(20) DEFAULT NULL,
  `pnumber` varchar(20) NOT NULL,
  `DateRegistered` date DEFAULT curdate(),
  `FullName` varchar(100) DEFAULT NULL,
  `Address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`UserID`, `Email`, `Password`, `Role`, `ICNumber`, `pnumber`, `DateRegistered`, `FullName`, `Address`) VALUES
(1, 'azimwan0@gmail.com', '40bd001563085fc35165', 'member', '123231', '', '2024-12-18', 'Wan', '2824E LORONG MENTERI2 JALAN SULTANAH'),
(4, 'johndoe@gmail.com', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'member', '908098899', '', '2025-01-10', 'John', 'lORONG2'),
(5, 'admin@example.com', 'd033e22ae348aeb5660fc2140aec35850c4da997', 'admin', '1123', '', '2025-01-13', 'Admin', 'Admin'),
(6, 'fahmi@gmail.com', '8cb2237d0679ca88db6464eac60da96345513964', 'member', '2147483647', '', '2025-01-14', 'Fahmi Bin Abu', 'Kuala Lumpur'),
(7, 'khairulaqib@gmail.com', '601f1889667efaebb33b8c12572835da3f027f78', 'admin', '031024101773', '0197586570', '2025-06-14', 'Khairul Aqib', 'No.56'),
(8, '123@gmail.com', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'member', '123', '123', '2025-06-14', 'khai', '123123'),
(9, 'chan@gmail.com', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'member', '061231678910', '0123456789', '2025-06-16', 'Chan', 'No.123, Jalan ABC, Taman DEF'),
(15, 'abc@gmail.com', '40bd001563085fc35165329ea1ff5c5ecbdbbeef', 'member', '011230052987', '0123456789', '2025-06-16', 'Hector', 'No.123, Jalan ABC, Taman DEF');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookhistory`
--
ALTER TABLE `bookhistory`
  ADD PRIMARY KEY (`HistoryID`),
  ADD KEY `BookID` (`BookID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`BookID`),
  ADD UNIQUE KEY `ISBN` (`ISBN`);

--
-- Indexes for table `borrowedbooks`
--
ALTER TABLE `borrowedbooks`
  ADD PRIMARY KEY (`BorrowID`),
  ADD KEY `BookID` (`BookID`),
  ADD KEY `UserID` (`UserID`);

--
-- Indexes for table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`CartID`),
  ADD KEY `UserID` (`UserID`),
  ADD KEY `BookID` (`BookID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`UserID`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD UNIQUE KEY `ICNumber` (`ICNumber`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookhistory`
--
ALTER TABLE `bookhistory`
  MODIFY `HistoryID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `BookID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `borrowedbooks`
--
ALTER TABLE `borrowedbooks`
  MODIFY `BorrowID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `cart`
--
ALTER TABLE `cart`
  MODIFY `CartID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `UserID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookhistory`
--
ALTER TABLE `bookhistory`
  ADD CONSTRAINT `bookhistory_ibfk_1` FOREIGN KEY (`BookID`) REFERENCES `books` (`BookID`),
  ADD CONSTRAINT `bookhistory_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`);

--
-- Constraints for table `borrowedbooks`
--
ALTER TABLE `borrowedbooks`
  ADD CONSTRAINT `borrowedbooks_ibfk_1` FOREIGN KEY (`BookID`) REFERENCES `books` (`BookID`),
  ADD CONSTRAINT `borrowedbooks_ibfk_2` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`);

--
-- Constraints for table `cart`
--
ALTER TABLE `cart`
  ADD CONSTRAINT `cart_ibfk_1` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`),
  ADD CONSTRAINT `cart_ibfk_2` FOREIGN KEY (`BookID`) REFERENCES `books` (`BookID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
