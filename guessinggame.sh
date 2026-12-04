#!/bin/bash

function count_files {
    find . -maxdepth 1 -type f -printf '.' | wc -c
}

correct=$(count_files)

echo "How many files are in the current directory?"

while true
do
    read -r -p "Enter your guess: " guess || exit 1

    if [[ ! "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a non-negative integer."
        continue
    fi

    if (( 10#$guess < correct ))
    then
        echo "Your guess is too low. Try again!"
    elif (( 10#$guess > correct ))
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! Your guess is correct!"
        break
    fi
done
