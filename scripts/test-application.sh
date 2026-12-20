#!/bin/bash

echo "================================"
echo " Calculator Application Testing"
echo "================================"

FILES=(
    "Web-Calculator/index.html"
    "Web-Calculator/src/web-calculator.html"
    "Web-Calculator/src/script.js"
    "Web-Calculator/src/style.css"
)

FAILED=0

for FILE in "${FILES[@]}"
do
    if [ -s "$FILE" ]; then
        echo "PASS: $FILE"
    else
        echo "FAIL: $FILE is missing or empty"
        FAILED=1
    fi
done

if [ "$FAILED" -eq 0 ]; then
    echo "================================"
    echo "All application checks passed!"
    exit 0
else
    echo "================================"
    echo "Application checks failed!"
    exit 1
fi
