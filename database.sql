-- Create Database
CREATE DATABASE IF NOT EXISTS prak9_db;
USE prak9_db;

-- Table for users
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Table for posts
CREATE TABLE IF NOT EXISTS posts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    article TEXT NOT NULL,
    author VARCHAR(255) NOT NULL,
    image_url VARCHAR(255) DEFAULT NULL,
    user_id INT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Sample Data for users (password: password123)
-- In a real application, passwords should be hashed (e.g., using password_hash() in PHP)
INSERT INTO users (name, email, password) VALUES 
('Admin User', 'admin@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi'),
('John Doe', 'john@example.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi');

-- Sample Data for posts
INSERT INTO posts (title, article, author, user_id) VALUES 
('Getting Started with React', 'React is a popular JavaScript library for building user interfaces...', 'Admin User', 1),
('Understanding Tailwind CSS', 'Tailwind CSS is a utility-first CSS framework for rapid UI development...', 'John Doe', 2),
('Vite vs Webpack', 'Vite is a modern build tool that provides a faster development experience...', 'Admin User', 1);
