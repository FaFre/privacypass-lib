#!/bin/bash
# Copy built libraries to Flutter plugin
# Run this after building libraries with build_android.sh, build_ios.sh, etc.

set -e

echo "📋 Copying libraries to Flutter plugin..."
echo "=========================================="
echo ""

# Determine script location
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PLUGIN_DIR="$SCRIPT_DIR/../../.."

if [ ! -d "$PLUGIN_DIR" ]; then
    echo "⚠️  Warning: Flutter plugin directory not found at $PLUGIN_DIR"
    echo "   Run this after creating the plugin:"
    echo "   flutter create --template=plugin --platforms=android,ios privacypass_ffi"
    echo ""
    exit 1
fi

cd "$PLUGIN_DIR"

FFI_TARGET_DIR="$SCRIPT_DIR/../target"

echo "  • Copying Android libraries..."
mkdir -p android/src/main/jniLibs/arm64-v8a
mkdir -p android/src/main/jniLibs/armeabi-v7a
mkdir -p android/src/main/jniLibs/x86_64
cp "$FFI_TARGET_DIR/aarch64-linux-android/release/libkagipp_ffi.so" android/src/main/jniLibs/arm64-v8a/
cp "$FFI_TARGET_DIR/armv7-linux-androideabi/release/libkagipp_ffi.so" android/src/main/jniLibs/armeabi-v7a/
cp "$FFI_TARGET_DIR/x86_64-linux-android/release/libkagipp_ffi.so" android/src/main/jniLibs/x86_64/
echo "    ✅ Android libraries copied"

if [ -f "$FFI_TARGET_DIR/universal/release/libkagipp_ffi.a" ]; then
    echo "  • Copying iOS libraries..."
    mkdir -p ios/Frameworks
    cp "$FFI_TARGET_DIR/universal/release/libkagipp_ffi.a" ios/Frameworks/
    echo "    ✅ iOS device library copied"
fi

if [ -f "$FFI_TARGET_DIR/aarch64-apple-ios-sim/release/libkagipp_ffi.a" ]; then
    echo "  • Copying iOS simulator library..."
    mkdir -p ios/Frameworks
    cp "$FFI_TARGET_DIR/aarch64-apple-ios-sim/release/libkagipp_ffi.a" ios/Frameworks/libkagipp_ffi_sim.a
    echo "    ✅ iOS simulator library copied"
fi

if [ -f "$FFI_TARGET_DIR/release/libkagipp_ffi.dylib" ]; then
    echo "  • Copying macOS library..."
    mkdir -p macos/Frameworks
    cp "$FFI_TARGET_DIR/release/libkagipp_ffi.dylib" macos/Frameworks/
    echo "    ✅ macOS library copied"
fi

echo ""
echo "✅ Libraries copied to Flutter plugin!"
echo ""
