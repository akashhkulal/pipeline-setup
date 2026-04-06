#!/bin/bash

cd /opt/node-test-app

echo "Installing..."
npm install

echo "Stopping old app..."
pkill node || true

echo "Starting app..."
nohup node index.js > app.log 2>&1 &
