CREATE DATABASE IF NOT EXISTS campus_events;
USE campus_events;

DROP TABLE IF EXISTS event_tags;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS waitlist;
DROP TABLE IF EXISTS feedback;
DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS event_categories;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE event_categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE tags (
    tag_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE events (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    organizer_id INT NOT NULL,
    category_id INT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    event_date DATE,
    event_time TIME,
    location VARCHAR(255),
    capacity INT,
    available_seats INT,
    status VARCHAR(50),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (organizer_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES event_categories(category_id)
);

CREATE TABLE registrations (
    registration_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    user_id INT NOT NULL,
    status VARCHAR(50),
    registered_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (event_id, user_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    user_id INT NOT NULL,
    rating INT,
    comments TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (event_id, user_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE waitlist (
    waitlist_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT NOT NULL,
    user_id INT NOT NULL,
    position INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (event_id, user_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE notifications (
    notif_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    event_id INT,
    message TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id)
);

CREATE TABLE event_tags (
    event_id INT NOT NULL,
    tag_id INT NOT NULL,
    note VARCHAR(255),
    PRIMARY KEY (event_id, tag_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id),
    FOREIGN KEY (tag_id) REFERENCES tags(tag_id)
);

INSERT INTO users (first_name, last_name, email, password_hash, role)
VALUES
('Maya', 'Nguyen', 'maya.organizer@umbc.edu', 'pw_hash_maya', 'organizer'),
('Jordan', 'Rivera', 'jordan.organizer@umbc.edu', 'pw_hash_jordan', 'organizer'),
('Sam', 'Patel', 'sam.student@umbc.edu', 'pw_hash_sam', 'user');

INSERT INTO event_categories (name)
VALUES ('Workshop'), ('Seminar'), ('Social Event'), ('Club Meeting');

INSERT INTO tags (name)
VALUES ('STEM'), ('Career'), ('Free Food'), ('First-Year Friendly');

INSERT INTO events (
    organizer_id, category_id, title, description, event_date, event_time,
    location, capacity, available_seats, status
) VALUES
(1, 1, 'Intro to Campus Event Management App',
 'Demo of the system with Q&A.',
 '2025-12-01', '14:00:00', 'ITE 231', 40, 35, 'Active'),

(2, 3, 'IS Student Networking Night',
 'Meet IS students and share project ideas.',
 '2025-12-05', '18:30:00', 'University Center Ballroom', 60, 58, 'Active');

INSERT INTO registrations (event_id, user_id, status)
VALUES
(1, 3, 'Registered'),
(2, 3, 'Registered');

INSERT INTO feedback (event_id, user_id, rating, comments)
VALUES
(1, 3, 5, 'Great session, very helpful!');

INSERT INTO waitlist (event_id, user_id, position)
VALUES
(2, 3, 1);

INSERT INTO notifications (user_id, event_id, message)
VALUES
(3, 1, 'You are registered for Intro to Campus Event Management App.'),
(3, 2, 'You are registered for IS Student Networking Night.');

INSERT INTO event_tags (event_id, tag_id, note)
VALUES
(1, 1, 'STEM-related'),
(1, 2, 'Career growth'),
(2, 3, 'Snacks provided'),
(2, 4, 'Good for first-year students');

