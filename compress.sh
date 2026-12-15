#!/bin/bash

# This script takes a file and a compression type as input.
# The compression type must be GZIP, XZ, BZIP2, ZIP, or TAR.
# It computes an MD5 hash of the file, then compresses the file using the requested
# compression type.

FILE=$1
ARCHIVE=$FILE.tar
ZIP=$FILE.zip
HASH=$FILE.md5
COMPRESSION=$2

#check if the file exists
if [[ ! -f $FILE ]]; then
    echo "ERROR: file does not exist: $FILE"
    exit 1
fi

# Create a digital fingerprint (MD5 hash) of the file and save it in a .md5 file
echo "Computing MD5 hash.."
md5sum $FILE > $HASH 

if [[ "$COMPRESSION" == GZIP ]]; then
    # Compress the file using gzip
    echo "Compressing $FILE using GZIP..."
    gzip $FILE

elif [[ "$COMPRESSION" == XZ ]]; then
    # Compress the file using xz
    echo "Compressing $FILE using XZ..."
    xz $FILE

elif [[ "$COMPRESSION" == BZIP2 ]]; then
    # Compress the $FILE using bzip2
    echo "Compressing $FILE using BZIP2..."
    bzip2 $FILE

elif [[ "$COMPRESSION" == ZIP ]]; then
    # Creates a new zip file ($ZIP) and puts $FILE inside it
    echo "Compressing $FILE into $ZIP using ZIP..."
    zip $ZIP $FILE

elif [[ "$COMPRESSION" == TAR ]]; then
    # Creates a new tar archive ($ARCHIVE) and put $FILE inside it 
    echo "Compressing $FILE into $ARCHIVE using TAR..."
    tar -czf $ARCHIVE $FILE
else
    echo "ERROR: invalid compression format: $COMPRESSION"
    exit 1
fi 