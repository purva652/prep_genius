import 'package:flutter/material.dart';
import 'package:prep_genius/pages/Auth%20_pages/auth_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// Initialize the FlutterLocalNotificationsPlugin
FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

// Function to show a test notification
Future<void> showTestNotification() async {
  var androidDetails = AndroidNotificationDetails(
    'channel_id', // Channel ID
    'channel_name', // Channel Name
    channelDescription: 'This is the description of the channel.',
    importance: Importance.high,
    priority: Priority.high,
    icon: 'app_icon',  // Replace with the correct icon name from your assets folder
  );

  var platformDetails = NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.show(
    0, // Notification ID
    'Test Notification', // Notification Title
    'This is a test notification from your Flutter app!', // Notification Body
    platformDetails, // Notification details
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with the generated Firebase configuration
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,  // Ensure this uses the correct options file
  );

  // Initialize notifications
  var androidInit = AndroidInitializationSettings('@mipmap/ic_launcher'); // Your app icon name
  var initSettings = InitializationSettings(android: androidInit);
  await flutterLocalNotificationsPlugin.initialize(initSettings);

  runApp(const MyApp());

  // Show test notification after app initialization
  showTestNotification();  // This will show the notification when the app starts
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Disables the debug banner
      home: AuthPage(),  // Start screen after Firebase initialization (AuthPage)
      theme: ThemeData(
        primarySwatch: Colors.teal,  // Set your app's primary theme color
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
    );
  }
}
