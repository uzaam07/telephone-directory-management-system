# ☎️ Telephone Directory Management System

A beginner-friendly Database Management System (DBMS) project built using MySQL that helps manage telephone directory records efficiently. This project demonstrates core database concepts such as table creation, CRUD operations, constraints, views, and stored procedures.

---

## 📖 Overview

The Telephone Directory Management System is designed to store and manage contact information such as names, phone numbers, email addresses, and locations.

The project allows users to:

- Add new contacts
- View all contacts
- Search contacts by name
- Update existing contact details
- Delete contacts
- Sort contacts alphabetically
- Generate contact summaries

This project is ideal for students learning Database Management Systems and SQL fundamentals.

---

## 🚀 Features

✅ Create and manage a telephone directory database

✅ Store contact details securely

✅ Perform CRUD operations

✅ Search contacts using exact or partial names

✅ Update phone numbers and other information

✅ Delete unwanted records

✅ View contacts in alphabetical order

✅ Count total contacts

✅ Use Stored Procedures

✅ Use SQL Views for simplified reporting

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| MySQL | Database Management |
| SQL | Data Definition & Manipulation |
| MySQL Workbench | Database Development Tool |

---

## 🗂️ Database Schema

### Contacts Table

```text
| Column | Data Type | Description |
|----------|------------|-------------|
| contact_id | INT | Primary Key |
| full_name | VARCHAR(100) | Contact Name |
| phone_number | VARCHAR(15) | Unique Phone Number |
| email | VARCHAR(100) | Email Address |
| address | VARCHAR(255) | Location |
| created_at | TIMESTAMP | Record Creation Time |
```
---

## 📌 Database Creation

```sql
CREATE DATABASE telephone_directory;

USE telephone_directory;
```

---

## 📌 Create Contacts Table

```sql
CREATE TABLE contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15) NOT NULL UNIQUE,
    email VARCHAR(100),
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

---

## 📌 Sample Data

```sql
INSERT INTO contacts
(full_name, phone_number, email, address)
VALUES
('Rahul Sharma', '9876543210', 'rahul@gmail.com', 'Bangalore'),
('Priya Patel', '9876543211', 'priya@gmail.com', 'Mumbai'),
('Amit Kumar', '9876543212', 'amit@gmail.com', 'Delhi'),
('Sneha Reddy', '9876543213', 'sneha@gmail.com', 'Hyderabad'),
('Arjun Singh', '9876543214', 'arjun@gmail.com', 'Chennai');
```

---

## 📊 SQL View

```sql
CREATE VIEW contact_summary AS
SELECT
contact_id,
full_name,
phone_number
FROM contacts;
```

---

## 🎯 Learning Outcomes

Through this project, I gained hands-on experience with:

- Database Design
- SQL Queries
- CRUD Operations
- Data Constraints
- Views
- Stored Procedures
- Database Management Concepts

---

## 🔮 Future Enhancements

- Build a Java or Python frontend
- Add user authentication
- Export contacts to CSV/PDF
- Add contact categories
- Implement backup and recovery features

---

## 👨‍💻 Author

- **Name:** Uzaam Shaad K
- **GitHub:** [uzaam07](https://github.com/uzaam07)
- **Portfolio:** [uzaam07.github.io](https://uzaam07.github.io/Portfolio/)
- **LinkedIn:** [linkedin.com/in/uzaamshaad](https://linkedin.com/in/uzaamshaad)

---
