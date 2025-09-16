#!/bin/bash

# Ensure Android environment is set
export ANDROID_HOME="${ANDROID_HOME:-$HOME/Library/Android/sdk}"
export ANDROID_NDK_HOME="${ANDROID_NDK_HOME:-$ANDROID_HOME/ndk/22.1.7171670}"

# Initialize gomobile (only needed once)
echo "Initializing gomobile..."
gomobile init

# Build iOS framework
echo "Building iOS framework..."
cd /Users/jinggangwang/gochess/ikatago-client/ikatagosdk
gomobile bind --target=ios -o ../../ikatago-ios-sdk/ikatagosdk.xcframework .
rm -rf ~/gochess/react-native-ikatago-sdk/ios/ikatagosdk.xcframework
gcp -RP ../../ikatago-ios-sdk/ikatagosdk.xcframework ~/gochess/react-native-ikatago-sdk/ios

# Build Android library
echo "Building Android library..."

# Gomobile should handle Android builds automatically with proper environment
# Only set optimization flags
export CGO_LDFLAGS="-O2 -g -s -w -Wl,-z,max-page-size=16384"

# Build with verbose output to debug any issues
gomobile bind -v --target=android -androidapi 21 -o ../../ikatago-android-sdk/ikatagosdk.aar .
gcp -RP ../../ikatago-android-sdk/ikatagosdk.aar ~/gochess/react-native-ikatago-sdk/android/libs