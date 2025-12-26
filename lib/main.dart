import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
      ),

      home: HomeApp(),
    );
  }
}

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Button & Snackbar Demo'),
        centerTitle: true,
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.pink, // Button background color
            foregroundColor: Colors.white, // Text color
            // 1. Set width larger than height for a horizontal rectangle
            // Size(Width, Height)
            minimumSize: const Size(200, 60),
            // 2. Define rectangle shape with slightly rounded corners
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                8,
              ), // Small radius for a modern rectangle
            ),
          ),
          onPressed: () {
            // Show a snackbar when the button is pressed

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Button is Pressed!'),
                backgroundColor: Colors.pink,
                duration: Duration(seconds: 4),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: Text('Tap Me', style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}
