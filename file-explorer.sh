# Name: file-explorer.bash
# Description: Lists all files, their size, and their type 
#   in a specific directory to console
# Author: Lawson Fairchild
# Email: <lawson.fairchild@student.cune.edu>

# Get the file path to the directory the user wishes to use
echo -e "Please enter a folder location:"
read file_path

# Go to the user's desired file path
cd $file_path

# Repeat for every file in the current directory
for file in *; do
    # Set the size and the extension of each file
    size=$(stat -c %s "$file" | numfmt --to=iec)
    extension=$(file --mime-type -b "$file")

    # Print the file path, the name of the file, the size of the file and filetype
    echo "$file_path    $file   $size   $extension"
done

