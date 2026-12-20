#!/bin/bash

echo "================================"
echo " Calculator Project Health Check"
echo "================================"

PROJECT_DIR="Web-Calculator"

if [ -f "$PROJECT_DIR/index.html" ]; then
    echo "Main HTML: Found"
else
    echo "Main HTML: Missing"
    exit 1
fi

if [ -f "$PROJECT_DIR/src/script.js" ]; then
    echo "JavaScript: Found"
else
    echo "JavaScript: Missing"
    exit 1
fi

if [ -f "$PROJECT_DIR/src/style.css" ]; then
    echo "CSS: Found"
else
    echo "CSS: Missing"
    exit 1
fi

if [ -d "$PROJECT_DIR/public/sounds" ]; then
    echo "Sound directory: Found"
else
    echo "Sound directory: Missing"
    exit 1
fi

echo "================================"
echo "Project check completed!"
echo "================================"
