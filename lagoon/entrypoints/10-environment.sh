#!/bin/sh

echo " ==> Setting Umami database URL"

if [ -z "${DATABASE_URL}" ]; then
    echo "Error: you must explicitly set DATABASE_URL"
    exit 1
fi

echo "OK!"

echo " ==> Setting HASH_SALT"
if [ -z "${HASH_SALT}" ]; then
    export HASH_SALT=$(openssl rand -base64 32)
else
    echo "Using existing HASH_SALT"
fi
echo "OK!"


