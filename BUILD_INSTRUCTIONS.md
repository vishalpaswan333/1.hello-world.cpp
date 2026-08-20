# 📱 Building APK for Number Guessing Game

This guide will help you build an APK file from the Number Guessing Game web app.

## Prerequisites

Before you start, make sure you have the following installed:

1. **Node.js** (v14 or higher)
   - Download from: https://nodejs.org/

2. **Java Development Kit (JDK)** (v11 or higher)
   - Download from: https://www.oracle.com/java/technologies/downloads/

3. **Android SDK**
   - Download Android Studio from: https://developer.android.com/studio
   - Install Android SDK Platform (API 31 or higher)

4. **Gradle** (usually comes with Android Studio)

## Step-by-Step Instructions

### 1. Install Cordova

Open your terminal/command prompt and run:

```bash
npm install -g cordova
```

### 2. Clone/Download This Repository

```bash
git clone https://github.com/vishalpaswan333/1.hello-world.cpp.git
cd 1.hello-world.cpp
```

### 3. Install Dependencies

```bash
npm install
```

### 4. Add Android Platform

```bash
cordova platform add android
```

This will download the necessary Android files (takes a few minutes).

### 5. Build APK

For **Debug APK** (for testing):
```bash
cordova build android
```

For **Release APK** (for distribution):
```bash
cordova build android --release
```

### 6. Locate Your APK

After the build completes, your APK will be at:

**Debug APK:**
```
platforms/android/app/build/outputs/apk/debug/app-debug.apk
```

**Release APK:**
```
platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk
```

## Environment Setup (If Needed)

If you encounter path issues, set these environment variables:

### Windows:
```bash
set ANDROID_SDK_ROOT=C:\Users\YourUsername\AppData\Local\Android\Sdk
set ANDROID_HOME=%ANDROID_SDK_ROOT%
set JAVA_HOME=C:\Program Files\Java\jdk-11
```

### macOS/Linux:
```bash
export ANDROID_SDK_ROOT=$HOME/Library/Android/sdk
export ANDROID_HOME=$ANDROID_SDK_ROOT
export JAVA_HOME=/usr/libexec/java_home
```

## Testing the APK

### On Emulator:
1. Open Android Studio
2. Create or start an Android Virtual Device (AVD)
3. Run: `cordova run android`

### On Real Device:
1. Enable **Developer Mode** on your Android device
2. Connect via USB
3. Allow USB debugging when prompted
4. Run: `cordova run android`

### Manual Installation:
1. Copy the APK file to your Android device
2. Open a file manager on the device
3. Tap the APK file to install

## Troubleshooting

### "cordova command not found"
- Make sure Node.js and Cordova are installed globally
- Run: `npm install -g cordova`

### "ANDROID_HOME not set"
- Set the environment variable (see Environment Setup above)
- Verify: `echo $ANDROID_HOME` (macOS/Linux) or `echo %ANDROID_HOME%` (Windows)

### Build fails with Gradle error
- Update Gradle and Android SDK tools
- Clear cache: `cordova clean android`
- Try building again: `cordova build android`

### APK is too large
- This is normal for a wrapped web app. Typical size: 20-50 MB

## Release Checklist

Before releasing to Google Play Store:

- [ ] Test on real devices
- [ ] Update version in `config.xml`
- [ ] Sign the release APK
- [ ] Test all game functionality
- [ ] Create icon and splash screen images (192x192 and 1024x1024 pixels)
- [ ] Add privacy policy if required

## Generate Signing Key (For Release APK)

To sign your release APK:

```bash
keytool -genkey -v -keystore release-key.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias release-key
```

Then sign the APK:

```bash
jarsigner -verbose -sigalg SHA1withRSA -digestalg SHA1 -keystore release-key.keystore platforms/android/app/build/outputs/apk/release/app-release-unsigned.apk release-key
```

## Support

If you encounter issues:
1. Check Cordova documentation: https://cordova.apache.org/docs/en/latest/
2. Check Android SDK documentation: https://developer.android.com/docs
3. Search Stack Overflow for your error message

---

Happy building! 🎉
