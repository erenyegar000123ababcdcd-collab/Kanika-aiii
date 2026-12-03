#!/data/data/com.termux/files/usr/bin/bash
set -e
echo "Checking Java and Gradle..."
java -version
gradle --version
echo "Building KANIKA AI debug APK..."
gradle assembleDebug
echo "APK: app/build/outputs/apk/debug/app-debug.apk"
