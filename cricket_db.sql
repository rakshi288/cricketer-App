USE cricket_db;

CREATE TABLE TEAM (
    team_id INT PRIMARY KEY AUTO_INCREMENT,
    team_name VARCHAR(50) NOT NULL UNIQUE,
    country VARCHAR(50) NOT NULL
);

CREATE TABLE PLAYER (
    player_id INT PRIMARY KEY AUTO_INCREMENT,
    player_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    country VARCHAR(50) NOT NULL,
    role VARCHAR(30) NOT NULL,
    team_id INT NOT NULL,

    CONSTRAINT fk_player_team
        FOREIGN KEY (team_id)
        REFERENCES TEAM(team_id)
);

CREATE TABLE `match` (
    match_id INT PRIMARY KEY AUTO_INCREMENT,
    team1_id INT NOT NULL,
    team2_id INT NOT NULL,
    match_date DATE NOT NULL,
    venue VARCHAR(100) NOT NULL,
    status VARCHAR(30) NOT NULL,

    FOREIGN KEY (team1_id) REFERENCES team(team_id),
    FOREIGN KEY (team2_id) REFERENCES team(team_id)
);

CREATE TABLE SCORE (
    score_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    runs INT DEFAULT 0,
    wickets INT DEFAULT 0,

    FOREIGN KEY (match_id) REFERENCES `match`(match_id),
    FOREIGN KEY (player_id) REFERENCES player(player_id)
);

CREATE TABLE BALL (
    ball_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    player_id INT NOT NULL,
    over_number INT NOT NULL,
    ball_number INT NOT NULL,
    runs INT DEFAULT 0,
    wickets INT DEFAULT 0,

    FOREIGN KEY (match_id) REFERENCES `match`(match_id),
    FOREIGN KEY (player_id) REFERENCES player(player_id)
);

CREATE TABLE INNINGS (
    innings_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    team_id INT NOT NULL,
    total_runs INT DEFAULT 0,
    total_wickets INT DEFAULT 0,
    overs DECIMAL(4,1) DEFAULT 0,

    FOREIGN KEY (match_id) REFERENCES `match`(match_id),
    FOREIGN KEY (team_id) REFERENCES team(team_id)
);

CREATE TABLE TOURNAMENT (
    tournament_id INT PRIMARY KEY AUTO_INCREMENT,
    tournament_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    venue VARCHAR(100)
);

CREATE TABLE TOURNAMENT_TEAM (
    tournament_id INT NOT NULL,
    team_id INT NOT NULL,

    PRIMARY KEY (tournament_id, team_id),

    FOREIGN KEY (tournament_id)
        REFERENCES TOURNAMENT(tournament_id),

    FOREIGN KEY (team_id)
        REFERENCES TEAM(team_id)
);

CREATE TABLE MATCH_RESULT (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT NOT NULL,
    winning_team_id INT,
    result_description VARCHAR(200),

    FOREIGN KEY (match_id) REFERENCES `match`(match_id),
    FOREIGN KEY (winning_team_id) REFERENCES team(team_id)
);

USE cricket_db;

INSERT INTO TEAM (team_name, country) VALUES
('India', 'India'),
('Australia', 'Australia'),
('England', 'England'),
('South Africa', 'South Africa'),
('New Zealand', 'New Zealand');

INSERT INTO PLAYER
(player_name, date_of_birth, country, role, team_id)
VALUES
('Virat Kohli', '1988-11-05', 'India', 'Batsman', 1),
('Rohit Sharma', '1987-04-30', 'India', 'Batsman', 1),
('Jasprit Bumrah', '1993-12-06', 'India', 'Bowler', 1),
('Pat Cummins', '1993-05-08', 'Australia', 'Bowler', 2),
('Steve Smith', '1989-06-02', 'Australia', 'Batsman', 2),
('Joe Root', '1990-12-30', 'England', 'Batsman', 3),
('Ben Stokes', '1991-06-04', 'England', 'All-Rounder', 3),
('Kagiso Rabada', '1995-05-25', 'South Africa', 'Bowler', 4),
('Kane Williamson', '1990-08-08', 'New Zealand', 'Batsman', 5);

INSERT INTO `match`
(match_date, venue, team1_id, team2_id, status)
VALUES
('2026-01-10', 'Mumbai', 1, 2, 'Completed'),
('2026-01-15', 'Chennai', 3, 4, 'Completed'),
('2026-02-05', 'Delhi', 1, 3, 'Completed'),
('2026-02-12', 'Bangalore', 2, 5, 'Completed'),
('2026-03-01', 'Kolkata', 4, 5, 'Upcoming');

INSERT INTO SCORE
(match_id, player_id, runs, wickets)
VALUES
(1, 1, 85, 0),
(1, 2, 45, 1),
(2, 3, 72, 2),
(2, 4, 38, 0),
(3, 5, 91, 1);

INSERT INTO BALL
(match_id, player_id, over_number, ball_number, runs, wickets)
VALUES
(1, 1, 1, 1, 0, 0),
(1, 2, 1, 2, 4, 0),
(2, 3, 2, 1, 1, 0),
(2, 4, 2, 2, 0, 1),
(3, 5, 3, 1, 6, 0);

INSERT INTO INNINGS
(match_id, team_id, total_runs, total_wickets, overs)
VALUES
(1, 1, 180, 6, 20),
(2, 3, 165, 8, 20),
(3, 1, 195, 5, 20),
(4, 2, 172, 7, 20),
(5, 4, 160, 9, 20);

INSERT INTO TOURNAMENT
(tournament_name, start_date, end_date, location)
VALUES
('IPL 2026', '2026-03-20', '2026-05-30', 'India'),
('World Cup 2026', '2026-06-01', '2026-07-15', 'England');

DESCRIBE TOURNAMENT; 

INSERT INTO TOURNAMENT
(tournament_name, start_date, end_date, venue)
VALUES
('IPL 2026', '2026-03-20', '2026-05-30', 'India'),                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              
('World Cup 2026', '2026-06-01', '2026-07-15', 'England');

INSERT INTO TOURNAMENT_TEAM
(tournament_id, team_id)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 4),
(2, 5);

INSERT INTO MATCH_RESULT
(match_id, winning_team_id, result_description)
VALUES
(1, 1, 'India won by 5 wickets'),
(2, 3, 'Australia won by 20 runs'),
(3, 1, 'India won by 6 wickets'),
(4, 2, 'England won by 3 wickets'),
(5, 4, 'South Africa won by 10 runs');

SELECT * FROM TEAM;
SELECT * FROM PLAYER;
SELECT * FROM `MATCH`;
SELECT * FROM SCORE;
SELECT * FROM BALL;
SELECT * FROM INNINGS;
SELECT * FROM TOURNAMENT;
SELECT * FROM TOURNAMENT_TEAM;
SELECT * FROM MATCH_RESULT;