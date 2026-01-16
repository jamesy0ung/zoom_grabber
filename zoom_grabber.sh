#!/bin/bash

ZOOM_URL="https://zoom.us/client/latest/Zoom.pkg?archType=arm64"

echo "Killing Zoom"
killall zoom.us

echo "Downloading Zoom installer"
curl -L -o /tmp/Zoom.pkg "$ZOOM_URL"

echo "Expanding package"
pkgutil --expand-full /tmp/Zoom.pkg /tmp/zoom

echo "Removing old Zoom installation"
rm -rf /Applications/zoom.us.app

echo "Installing Zoom to /Applications"
mv /tmp/zoom/zoomus.pkg/Payload/zoom.us.app /Applications/

echo "Cleaning up"
rm -rf /tmp/Zoom.pkg /tmp/zoom

echo "Opening new Zoom"
open /Applications/zoom.us.app
