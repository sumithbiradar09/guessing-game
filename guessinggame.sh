#!/bin/bash

# Function to count number of files
function get_file_count {
    echo $(ls -1 | wc -l)
}

echo "Welcome to the Guessing Game!"
echo "Guess how many files are in the current directory."

file_count=$(get_file_count)
guess=-1

while [[ $guess -ne $file_count ]]; do
    read -p "Enter your guess: " guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [[ $guess -lt $file_count ]]; then
        echo "Too low!"
    elif [[ $guess -gt $file_count ]]; then
        echo "Too high!"
    fi
done

echo "Congratulations! You guessed correctly. There are $file_count files."
