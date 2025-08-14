import 'package:flutter/material.dart';
import 'package:flutter_demo_2/global/global.parameter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb) {
    await dotenv.load(fileName: ".env");
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // Define your colors in one place
  static const Color primaryColor = Colors.deepOrange;
  static const Color accentColor = Color(0xFFff9800);
  static const Color backgroundColor = Color(0xFFF5F5F5);
  static const Color textColor = Colors.deepOrange;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: GlobalParameters.routes,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true, // optional modern design
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          secondary: accentColor,
          background: backgroundColor,
        ),
        scaffoldBackgroundColor: backgroundColor,
        appBarTheme: AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 22, color: textColor),
          bodyMedium: TextStyle(fontSize: 18, color: textColor),
          titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textColor),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      ),
    );
  }
}
