-- =========================================
-- AI LEARNING RESOURCE DATABASE PROJECT
-- =========================================

-- CREATE DATABASE

CREATE DATABASE AI_Learning_Resource_DB;

USE AI_Learning_Resource_DB;

-- =========================================
-- CREATE TABLES
-- =========================================

-- CATEGORIES TABLE

CREATE TABLE Categories (
    Category_Id INT PRIMARY KEY AUTO_INCREMENT,
    Category_Name VARCHAR(100) NOT NULL
);

-- PLATFORMS TABLE

CREATE TABLE Platforms (
    Platform_Id INT PRIMARY KEY AUTO_INCREMENT,
    Platform_Name VARCHAR(100),
    Website_Link VARCHAR(255)
);

-- INSTRUCTORS TABLE

CREATE TABLE Instructors (
    Instructor_Id INT PRIMARY KEY AUTO_INCREMENT,
    Instructor_Name VARCHAR(100),
    Specialization VARCHAR(100)
);

-- RESOURCES TABLE

CREATE TABLE Resources (
    Resource_Id INT PRIMARY KEY AUTO_INCREMENT,

    Resource_Title VARCHAR(255),

    Category_Id INT,
    Platform_Id INT,
    Instructor_Id INT,

    Difficulty_Level VARCHAR(50),

    Duration_Hours INT,

    Rating DECIMAL(2,1),

    FOREIGN KEY (Category_Id)
    REFERENCES Categories(Category_Id),

    FOREIGN KEY (Platform_Id)
    REFERENCES Platforms(Platform_Id),

    FOREIGN KEY (Instructor_Id)
    REFERENCES Instructors(Instructor_Id)
);

-- CERTIFICATIONS TABLE

CREATE TABLE Certifications (
    Certification_Id INT PRIMARY KEY AUTO_INCREMENT,

    Certification_Name VARCHAR(255),

    Platform_Id INT,

    Cost VARCHAR(50),

    FOREIGN KEY (Platform_Id)
    REFERENCES Platforms(Platform_Id)
);

-- AI TOOLS TABLE

CREATE TABLE AI_Tools (
    Tool_Id INT PRIMARY KEY AUTO_INCREMENT,

    Tool_Name VARCHAR(100),

    Tool_Category VARCHAR(100),

    Free_Or_Paid VARCHAR(50)
);

-- =========================================
-- INSERT DATA
-- =========================================

-- INSERT CATEGORIES

INSERT INTO Categories (Category_Name)

VALUES
('Machine Learning'),
('Deep Learning'),
('Data Science'),
('Computer Vision'),
('Natural Language Processing');

-- INSERT PLATFORMS

INSERT INTO Platforms
(
    Platform_Name,
    Website_Link
)

VALUES
(
    'Coursera',
    'https://coursera.org'
),

(
    'Udemy',
    'https://udemy.com'
),

(
    'freeCodeCamp',
    'https://freecodecamp.org'
),

(
    'Kaggle',
    'https://kaggle.com'
),

(
    'edX',
    'https://edx.org'
);

-- INSERT INSTRUCTORS

INSERT INTO Instructors
(
    Instructor_Name,
    Specialization
)

VALUES
(
    'Andrew Ng',
    'Machine Learning'
),

(
    'Jose Portilla',
    'Data Science'
),

(
    'Jeremy Howard',
    'Deep Learning'
),

(
    'David Malan',
    'Computer Science'
),

(
    'Sebastian Raschka',
    'AI Research'
);

-- INSERT RESOURCES

INSERT INTO Resources
(
    Resource_Title,
    Category_Id,
    Platform_Id,
    Instructor_Id,
    Difficulty_Level,
    Duration_Hours,
    Rating
)

VALUES
(
    'Machine Learning Specialization',
    1,
    1,
    1,
    'Beginner',
    60,
    4.9
),

(
    'Python for Data Science',
    3,
    2,
    2,
    'Beginner',
    40,
    4.7
),

(
    'Deep Learning Fundamentals',
    2,
    5,
    3,
    'Intermediate',
    75,
    4.8
),

(
    'AI for Everyone',
    1,
    1,
    1,
    'Beginner',
    12,
    4.9
),

(
    'Computer Vision Basics',
    4,
    4,
    5,
    'Intermediate',
    30,
    4.6
);

-- INSERT CERTIFICATIONS

INSERT INTO Certifications
(
    Certification_Name,
    Platform_Id,
    Cost
)

VALUES
(
    'Google Data Analytics',
    1,
    '$49/month'
),

(
    'IBM AI Certificate',
    5,
    '$99'
),

(
    'Python Data Science Bootcamp',
    2,
    '$20'
);

-- INSERT AI TOOLS

INSERT INTO AI_Tools
(
    Tool_Name,
    Tool_Category,
    Free_Or_Paid
)

VALUES
(
    'TensorFlow',
    'Deep Learning',
    'Free'
),

(
    'PyTorch',
    'Machine Learning',
    'Free'
),

(
    'ChatGPT',
    'Natural Language Processing',
    'Paid'
),

(
    'Kaggle',
    'Data Science',
    'Free'
),

(
    'Hugging Face',
    'NLP',
    'Free'
);

-- =========================================
-- DISPLAY ALL TABLES DATA
-- =========================================

SELECT * FROM Categories;

SELECT * FROM Platforms;

SELECT * FROM Instructors;

SELECT * FROM Resources;

SELECT * FROM Certifications;

SELECT * FROM AI_Tools;

-- =========================================
-- SQL QUERIES
-- =========================================

-- VIEW ALL RESOURCES

SELECT * FROM Resources;

-- RESOURCES WITH PLATFORM & INSTRUCTOR

SELECT
    Resources.Resource_Title,

    Platforms.Platform_Name,

    Instructors.Instructor_Name,

    Resources.Rating

FROM Resources

JOIN Platforms
ON Resources.Platform_Id =
Platforms.Platform_Id

JOIN Instructors
ON Resources.Instructor_Id =
Instructors.Instructor_Id;

-- BEGINNER LEVEL COURSES

SELECT Resource_Title

FROM Resources

WHERE Difficulty_Level =
'Beginner';

-- TOP RATED RESOURCES

SELECT
    Resource_Title,
    Rating

FROM Resources

WHERE Rating >= 4.8;

-- COUNT COURSES PER CATEGORY

SELECT
    Categories.Category_Name,

    COUNT(Resources.Resource_Id)
    AS Total_Resources

FROM Resources

JOIN Categories
ON Resources.Category_Id =
Categories.Category_Id

GROUP BY Categories.Category_Name;

-- NESTED QUERY

SELECT Platform_Name

FROM Platforms

WHERE Platform_Id IN
(
    SELECT Platform_Id

    FROM Resources

    WHERE Rating > 4.8
);

-- =========================================
-- END OF PROJECT
-- =========================================