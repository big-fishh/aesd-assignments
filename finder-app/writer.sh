#!/bin/bash

if [ $# -ne 2 ]
then
	echo "Must specify path to a file and string to write"
	exit 1
fi

writefile=$1
writestr=$2

IFS='/' read -ra path_array <<< "$writefile"
unset path_array[-1]
path=""
for snip in "${path_array[@]}"; do
	path+="$snip"
	path+="/"
done

if [ ! -d "$path" ]
then
	mkdir -p "$path"	
	# echo "Specified directory does not exist"
	# exit 1
fi

echo ${writestr} > ${writefile}

if [ $? -ne 0 ]
then
	echo "file does not exist and could not be created"
	exit 1
fi	
