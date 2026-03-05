--
-- PostgreSQL database dump
--

DROP DATABASE IF EXISTS number_guess;
CREATE DATABASE number_guess;

\connect number_guess

--
-- Table: users
--

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(22) UNIQUE NOT NULL
);

--
-- Table: games
--

CREATE TABLE games (
  game_id SERIAL PRIMARY KEY,
  user_id INT NOT NULL REFERENCES users(user_id),
  guesses INT NOT NULL
);

--
-- Sequence reset (optional but clean)
--

ALTER SEQUENCE users_user_id_seq RESTART WITH 1;
ALTER SEQUENCE games_game_id_seq RESTART WITH 1;

--
-- End of dump
--
