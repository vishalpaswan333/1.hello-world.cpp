#!/bin/bash

# Quick Build Script for Number Guessing Game APK
# This script automates the APK building process

echo "🎮 Number Guessing Game - APK Builder"
echo "======================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install it from https://nodejs.org/"
    exit 1
fi

echo "✅ Node.js found: $(node --version)"

# Check if Cordova is installed globally
if ! command -v cordova &> /dev/null; then
    echo ""
    echo "📦 Installing Cordova globally..."
    npm install -g cordova
fi

echo "✅ Cordova found: $(cordova --version)"

# Install project dependencies
echo ""
echo "📦 Installing project dependencies..."
npm install

# Add Android platform if not exists
echo ""
echo "🤖 Adding Android platform..."
cordova platform add android 2>/dev/null || echo "Android platform already added"

# Build Debug APK
echo ""
echo "🔨 Building Debug APK..."
cordova build android

# Check if build was successful
if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Build successful!"
    echo ""
    echo "📱 Your APK is ready at:"
    echo "   platforms/android/app/build/outputs/apk/debug/app-debug.apk"
    echo ""
    echo "To build a release APK, run:"
    echo "   cordova build android --release"
else
    echo "❌ Build failed. Please check the errors above."
    exit 1
fi
