import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Ensure this is imported
import 'firebase_options.dart'; // Import this file

import 'package:social_app_final/screens/login_screen.dart';
import 'package:social_app_final/screens/home_screen.dart';
import 'package:social_app_final/screens/chat_screen.dart';
import 'package:social_app_final/screens/profile_screen.dart';
import 'package:social_app_final/screens/settings_screen.dart';
import 'package:social_app_final/screens/edit_profile_screen.dart';
import 'package:social_app_final/screens/account_management_screen.dart';
import 'package:social_app_final/screens/register_screen.dart';

void main() async {
  // Ensure that Flutter is initialized before using Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with the options for the current platform
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DreamChat',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF527DA3),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFF527DA3),
          foregroundColor: Colors.white,
        ),
      ),
      home: const LoginScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/chat': (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          if (args is Map) {
            return ChatScreen(
              embeddedPeerId: args['peerId'] as String?,
              embeddedPeerName: args['peerName'] as String?,
            );
          }
          return const ChatScreen();
        },
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/edit_profile': (context) => const EditProfileScreen(),
        '/account_management': (context) => const AccountManagementScreen(),
        '/register': (context) => const RegisterScreen(),
      },
    );
  }
}
