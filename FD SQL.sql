drop database if exists Fashion_Desing;
create database  Fashion_Desing;

use  Fashion_Desing;


CREATE TABLE Students (
    StudentID varchar(200) PRIMARY KEY,
    Age varchar(50),
    DegreeProgram VARCHAR(100)
);

CREATE TABLE ClothingPreferences (
	ClothingPreferencesID int auto_increment primary key, 
    StudentID varchar(100),
    ClothingCategory VARCHAR(250),
    PrimaryClothingType VARCHAR(250),
    FabricPreferences VARCHAR(250),
    FashionStyle varchar(250),
    ColorPreferences VARCHAR(250),
    ClothingSize VARCHAR(100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- Create ShoePreferences table
CREATE TABLE ShoePreferences (
    ShoePreferenceID INT auto_increment primary key,
    StudentID varchar(100),
    ShoeType VARCHAR(250),
    ShoeBrand varchar(200),
    ShoeMaterials varchar(100),
    ShoeColor VARCHAR(250),
    ShoeBrandPreference VARCHAR(250),
    ShoeSize varchar(250),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- Create FragrancePreferences table
CREATE TABLE FragrancePreferences (
    FragrancePreferenceID INT PRIMARY KEY auto_increment,
    StudentID varchar(100),
    FragranceType VARCHAR(250),
    PerfumeType VARCHAR(250),
    PerfumeBrand varchar(100) ,
    PerfumeBudget varchar(100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);



-- Create EyeglassesPreferences table
CREATE TABLE EyeglassesPreferences (
    EyeglassesPreferenceID INT PRIMARY KEY auto_increment,
    StudentID varchar(100),
    EyeglassesType VARCHAR(250),
    FrameStyle VARCHAR(250),
    FrameColor VARCHAR(250),
    EyeglassesBudget varchar(100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- Create WatchPreferences table
CREATE TABLE WatchPreferences (
    WatchPreferenceID INT PRIMARY KEY auto_increment,
    StudentID varchar(100),
    WatchType VARCHAR(250),
    WatchFeatures VARCHAR(100),
    WatchMaterial varchar(100),
    WatchBudget varchar(100),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
    
);

