
#!/bin/bash

# Function to count files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l
}

files=$(count_files)

echo "Welcome to the Guessing Game!"
echo "Guess how many files are in the current directory."

while true
do
    read -p "Enter your guess: " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    elif [ "$guess" -lt "$files" ]; then
        echo "Too low! Try again."
    elif [ "$guess" -gt "$files" ]; then
        echo "Too high! Try again."
    else
        echo "Congratulations! You guessed correctly!"
        break
    fi
done
s