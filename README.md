# SSIS_Excel_Merge_To_SQL
This project demonstrates a basic SSIS ETL pipeline that ingests employee data from an Excel source file and loads it into a SQL Server database. The package focuses on Excel-to-SQL data ingestion and produces a deployable SSIS package (.ispac) for execution via SSISDB.


🎯 Project Objective

Design and implement an SSIS package that:

Reads multiple Excel files from a specified folder

Dynamically assigns Excel file paths at runtime

Iterates through each file using a Foreach Loop Container

Appends data from all Excel files into one SQL Server table

Supports scalable and maintainable ETL execution

🛠 Tools & Technologies

SSIS (SQL Server Integration Services)

Microsoft Excel

SQL Server

Visual Studio (SSDT)

📊 Source Files

Multiple Excel files stored in a single directory:

File1.xlsx

<img width="679" height="391" alt="Screenshot 2026-02-09 172006" src="https://github.com/user-attachments/assets/472b10ce-ed1a-4398-90e3-a93046489841" />


File2.xlsx

<img width="658" height="392" alt="Screenshot 2026-02-09 172044" src="https://github.com/user-attachments/assets/e5c90ba5-572f-4a32-bbd3-936255ce0c8c" />


File3.xlsx

<img width="662" height="408" alt="Screenshot 2026-02-09 172117" src="https://github.com/user-attachments/assets/dba9e8c9-2b53-4a3c-9a3b-469317e0c28e" />


Notes:

All Excel files share the same schema

Column order and data types must be consistent

Files must be closed before execution

🧩 Package Architecture

The SSIS package consists of two primary components:

🔹 Control Flow

<img width="1919" height="976" alt="image" src="https://github.com/user-attachments/assets/4bd9e7a4-1f09-444f-9db8-1f3da0b6e70e" />


🔹 Data Flow

<img width="1916" height="978" alt="image" src="https://github.com/user-attachments/assets/a6691cb0-fad2-4ff0-b772-3f42b4b98cb9" />


🔁 Control Flow Design
1️⃣Execute SQL Task
Purpose: Create Table For Inserting Data if it not exists and Truncate If any old data Already in Table
### Sql Command:
IF NOT EXISTS (
    SELECT 1
    FROM sys.tables
    WHERE name = 'task2_maintable'
      AND schema_id = SCHEMA_ID('dbo')
)
BEGIN
    CREATE TABLE dbo.task2_maintable
    (
        id INT,
        name VARCHAR(46) NOT NULL,
        email VARCHAR(46) NOT NULL,
        gender VARCHAR(1) NOT NULL,
        salary INT,
        Joining_date DATE
    );
END;
TRUNCATE TABLE task2_maintable;
2️⃣ Foreach Loop Container

Purpose:
Iterates through all Excel files in the source folder.

Configuration Highlights:

Enumerator: Foreach File Enumerator

File filter: *.xlsx

Retrieves full file path into an SSIS variable

<img width="830" height="766" alt="image" src="https://github.com/user-attachments/assets/73b7419f-163e-42f3-bcb7-2d23816b8291" />


2️⃣ Data Flow Task

Executes the ETL logic for each Excel file identified by the Foreach Loop.

<img width="1919" height="970" alt="image" src="https://github.com/user-attachments/assets/94db6a48-4c1b-434a-bfdd-9e3001750c68" />


🔹 Step 1 – Excel Source

Reads data from Excel file provided dynamically by the loop variable

Uses a dynamic Excel Connection Manager


<img width="834" height="820" alt="image" src="https://github.com/user-attachments/assets/1b799377-3230-4a52-a601-adbd63c87554" />


🔹 Step 2 – Data Conversion
Purpose:To convert Data into specific Format
<img width="840" height="649" alt="image" src="https://github.com/user-attachments/assets/5a959168-6f9b-4d1a-8466-c036b6095db8" />


🔹 Step 3 – OLE DB Destination

Loads data into SQL Server

Data access mode: Table or View – Fast Load

Append mode enabled:

<img width="842" height="825" alt="image" src="https://github.com/user-attachments/assets/ae4850e4-5e0e-4bcf-99fb-11a425f84113" />

Mapping Of Column:

<img width="827" height="498" alt="image" src="https://github.com/user-attachments/assets/9e8cde1c-ac6f-429a-b735-5dd1e4770674" />

🧠 Dynamic Configuration
🔹 Excel Connection Manager

Excel file path set using an expression

Expression references loop variable

@[User::ExcelFilePath]


<img width="573" height="427" alt="image" src="https://github.com/user-attachments/assets/38bb7275-fc42-47a7-8547-8b2a88441f55" />

✅ Execution & Validation

Package executes once per Excel file

All rows from all files are appended into the target table

Validation Query:
SELECT * FROM task2_maintable;
SELECT COUNT(*) FROM task2_maintable;


<img width="599" height="337" alt="image" src="https://github.com/user-attachments/assets/411a02c0-1120-462f-8462-68aa153dcf6e" />
