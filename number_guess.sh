#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Prompt for username
echo "Enter your username:"
read USERNAME

# Check if user exists
USER_DATA=$($PSQL "SELECT user_id, games_played, best_game FROM users WHERE username='$USERNAME';")

if [[ -z $USER_DATA ]]; then
  # New user
  echo "Welcome, $USERNAME! It looks like this is your first time here."
  # Insert new user
  INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME');")
  GAMES_PLAYED=0
  BEST_GAME=0
else
  IFS='|' read USER_ID GAMES_PLAYED BEST_GAME <<< "$USER_DATA"
  #echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
  #echo ""
fi

# Generate secret number
SECRET=$(( RANDOM % 1000 + 1 ))
NUM_GUESSES=0

echo "Guess the secret number between 1 and 1000:"

while true; do
  read GUESS
  ((NUM_GUESSES++))
  
  # Check if input is an integer
  if ! [[ $GUESS =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"
    continue
  fi

  # Check guess
  if (( GUESS < SECRET )); then
    echo "It's higher than that, guess again:"
  elif (( GUESS > SECRET )); then
    echo "It's lower than that, guess again:"
  else
    echo "You guessed it in $NUM_GUESSES tries. The secret number was $SECRET. Nice job!"
    break
    #echo ""
    # Update user stats
    if [[ $GAMES_PLAYED -eq 0 || $NUM_GUESSES -lt $BEST_GAME ]]; then
      BEST_GAME=$NUM_GUESSES
    fi
    ((GAMES_PLAYED++))
    $PSQL "UPDATE users SET games_played=$GAMES_PLAYED, best_game=$BEST_GAME WHERE username='$USERNAME';"
    break
  fi
done