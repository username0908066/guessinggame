#!/usr/bin/env bash

function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

correct=$(count_files)
guess=-1

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true
do
    echo "Enter your guess:"
    read -r guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]
    then
        echo "Please enter a valid positive integer or zero."
    elif [[ $((10#$guess)) -lt $correct ]]
    then
        echo "Your guess is too low. Try again!"
    elif [[ $((10#$guess)) -gt $correct ]]
    then
        echo "Your guess is too high. Try again!"
    else
        echo "Congratulations! Your guess is correct!"
        break
    fi
done