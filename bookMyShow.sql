USE bookmyshow;
CREATE TABLE City (
    city_id INT PRIMARY KEY,
    city_name VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Theatre (
    theatre_id INT PRIMARY KEY,
    theatre_name VARCHAR(100) NOT NULL,
    city_id INT NOT NULL,
    FOREIGN KEY (city_id) REFERENCES City(city_id)
);

CREATE TABLE Screen (
    screen_id INT PRIMARY KEY,
    theatre_id INT NOT NULL,
    screen_name VARCHAR(50),
    capacity INT,
    FOREIGN KEY (theatre_id) REFERENCES Theatre(theatre_id)
);
CREATE TABLE Movie (
    movie_id INT PRIMARY KEY,
    movie_name VARCHAR(100) NOT NULL,
    duration_minutes INT,
    language VARCHAR(30)
);
CREATE TABLE Shows (
    show_id INT PRIMARY KEY,
    screen_id INT NOT NULL,
    movie_id INT NOT NULL,
    show_date DATE NOT NULL,
    show_time TIME NOT NULL,
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id)
);


INSERT INTO City VALUES (1, 'Mumbai');
INSERT INTO City VALUES (2, 'Pune');

INSERT INTO Theatre VALUES(101, 'PVR Phoenix Mall', 1);
INSERT INTO Theatre VALUES(102, 'INOX Amanora', 2);

INSERT INTO Screen VALUES
(201, 101, 'Screen 1', 200),
(202, 101, 'Screen 2', 150);

INSERT INTO Movie VALUES
(301, 'Inception', 148, 'English'),
(302, 'Interstellar', 169, 'English');

INSERT INTO Show VALUES
(401, 201, 301, '2026-01-20', '10:00'),
(402, 201, 301, '2026-01-20', '14:00'),
(403, 202, 302, '2026-01-20', '18:30'),
(404, 202, 302, '2026-01-21', '11:00');
