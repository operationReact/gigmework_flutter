# Gigmework

A Flutter app for a freelance marketplace, targeting Android, iOS, and Web.

## App status
- Cross-platform UI scaffolded with a simple landing page (lib/main.dart)
- Branding aligned across Android, iOS, and Web
- Basic widget test updated (test/widget_test.dart)

## Prereqs
- Flutter SDK installed (stable channel recommended)
- Android Studio + Android SDK for Android builds
- Xcode (on macOS) for iOS builds
- Chrome (optional) for Web run

## Quick start
```bash
flutter clean
flutter pub get
flutter test
```

### Run (dev)
- Android: `flutter run -d android`
- iOS (macOS only): `flutter run -d ios`
- Web: `flutter run -d chrome`

### Build (release)
- Android APK: `flutter build apk --release`
- Android App Bundle: `flutter build appbundle --release`
- Web: `flutter build web --release`
- iOS (macOS only):
  - `cd ios && pod install` (if needed)
  - Open `ios/Runner.xcworkspace` in Xcode
  - Select a Team, set Bundle ID, then Product > Archive

Artifacts:
- Android APK: `build/app/outputs/flutter-apk/app-release.apk`
- Android AAB: `build/app/outputs/bundle/release/app-release.aab`
- Web site: `build/web/` (deploy to any static host)

## Customization
- App name:
  - Android label: `android/app/src/main/AndroidManifest.xml` (android:label)
  - iOS display name: `ios/Runner/Info.plist` (CFBundleDisplayName/CFBundleName)
  - Web title/manifest: `web/index.html` and `web/manifest.json`
- Application ID / Bundle ID:
  - Android: `android/app/build.gradle.kts` (defaultConfig.applicationId)
  - iOS: Xcode > Runner target > General > Bundle Identifier

## Notes
- iOS builds require macOS with Xcode. On Windows/Linux, prepare code here and archive on a Mac.
- Consider setting up signing configs for Android release and adding a splash/icon later.
