import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      case TargetPlatform.fuchsia:
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDsLsI5rrpC0oEDNWunh9BAFaeKvgVJJPo',
    appId: '1:51307131706:web:829b666025278892451603',
    messagingSenderId: '51307131706',
    projectId: 'blood-connect-17f1d',
    authDomain: 'blood-connect-17f1d.firebaseapp.com',
    storageBucket: 'blood-connect-17f1d.firebasestorage.app',
    measurementId: 'G-8M22ZPQ1Q0',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCzg57NvS2akGqgykTmAXlEgiRTn7U8iPc',
    appId: '1:51307131706:android:b575afd8c3b8a157451603',
    messagingSenderId: '51307131706',
    projectId: 'blood-connect-17f1d',
    storageBucket: 'blood-connect-17f1d.firebasestorage.app',
  );
}
