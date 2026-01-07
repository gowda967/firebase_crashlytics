import 'package:flutter/material.dart';

class ErrorScreen extends StatelessWidget {
  final FlutterErrorDetails errorDetails;

  const ErrorScreen({required this.errorDetails, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          selectionColor: Colors.white,
          errorDetails.exceptionAsString(),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
