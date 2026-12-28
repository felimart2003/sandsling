# Sandsling

A one-button sand-dune arcade game for the browser and Android. Hold to dive, release to glide, and land smoothly to build speed. Earn coins and unlock six skins.

## Play locally

Open `site/index.html` in a modern browser. Progress is stored on the device.

## Android

The Android app wraps the same game in a WebView. The publishing workflow builds a debug APK with Gradle 8.9, JDK 17 and Android SDK 35. For a local build, install these prerequisites and run `gradle :app:assembleDebug` inside `android`. The APK is written to `android/app/build/outputs/apk/debug/app-debug.apk`.

## Publish

Install Git and GitHub CLI, then run `powershell -ExecutionPolicy Bypass -File publish.ps1` from this folder. The script creates a public repository named `sandsling` for the signed-in GitHub user, enables GitHub Pages using Actions, and starts the publishing workflow. If the repository already exists, inspect it before publishing.

The workflow publishes the website and uploads the Android debug APK to the `latest` release. The Android build is intended for sideloading and is not a Play Store release.
