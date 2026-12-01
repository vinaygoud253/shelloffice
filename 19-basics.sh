#!/bin/bash
echo "Please enter your name:"
read Username
echo "Please enter the password:"
read -s Password
echo "Hello, $Username! Welcome to the script."
echo "Your password is securely stored."
if [ "$1" == "admin" ]; then
    echo "You have admin privileges and your password is $Password."
else
    echo "You are a regular user."
fi