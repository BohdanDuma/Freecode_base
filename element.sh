#!/bin/bash

# Використовуємо аргумент -t (тільки дані) та --no-align
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Пошук елемента
QUERY="SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius \
FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) \
WHERE atomic_number::text = '$1' OR symbol = '$1' OR name = '$1';"

RESULT=$($PSQL "$QUERY")

if [[ -z $RESULT ]]
then
  echo "I could not find that element in the database."
else
  # Розбиваємо результат на змінні за допомогою IFS
  echo "$RESULT" | while IFS="|" read AN NAME SYMBOL TYPE MASS MPC BPC
  do
    echo "The element with atomic number $AN is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MPC celsius and a boiling point of $BPC celsius."
  done
fi