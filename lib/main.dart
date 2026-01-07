import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebse_crashlytics_app/Presentation/screens/home_page.dart';
import 'package:firebse_crashlytics_app/components/error_screen.dart';
import 'package:firebse_crashlytics_app/firebase_options.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //You can automatically catch all errors that are thrown within the Flutter framework
  FlutterError.onError = (errorDetails) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigatorKey.currentState?.pushReplacement(
        MaterialPageRoute(
          builder: (context) => ErrorScreen(errorDetails: errorDetails),
        ),
      );
    });
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  //To catch asynchronous errors that aren't handled by the Flutter framework,
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  // catches errors routed through Dart Zones (common “async” cases)
  runZonedGuarded(() => runApp(const MyApp()), (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  });
  // runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: HomePage(),
    );
  }
}
