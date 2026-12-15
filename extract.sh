#!/bin/bash

# This script takes an archive or compressed file and a hash file as input.
# It decompresses/extracts the archive based on its extension. 
# It then hashes the extracted file and checks whether the result equals the hash file.

ARCHIVE=$1
FILE="${ARCHIVE%.*}"
HASH=$2

if [[ ! -f $ARCHIVE ]]; then
    echo "ERROR: archive does not exist: $ARCHIVE"
    exit 1
fi

if [[ ! -f $HASH ]]; then
    echo "ERROR: hash does not exist: $HASH"
    exit 1
fi

if [[ "$ARCHIVE" == *.gz ]]; then
    # Decompress the .gz file back to its original file using gzip -d
      echo "Decompressing $ARCHIVE using GZIP..."
      gzip -d $ARCHIVE 

elif [[ "$ARCHIVE" == *.xz ]]; then
    # Decompress the .xz file back to its original file using xz -d
      echo "Decompressing $ARCHIVE using XZ..."
      xz -d $ARCHIVE 

elif [[ "$ARCHIVE" == *.bz2 ]]; then
    # Decompress the .bz2 file back to its original file using bzip2 -d
      echo "Decompressing $ARCHIVE using BZIP2..."
      bzip2 -d $ARCHIVE 

elif [[ "$ARCHIVE" == *.zip ]]; then
    # Extracts the original file out of the .zip archive using unzip
    echo "Extracting $ARCHIVE using UNZIP..."
    unzip -o $ARCHIVE 


elif [[ "$ARCHIVE" == *.tar ]]; then
    # Extracts the original file out of the .tar archive using tar -xf
    echo "Extracting $ARCHIVE using TAR..."
    tar -xf $ARCHIVE 

else
    echo "ERROR: invalid archive format: $ARCHIVE"
    exit 1
fi

# Calculates the MD5 hash of the extracted file and compare it to the saved hash
echo "Verifying MD5 hash for $FILE..."
md5sum -c $HASH