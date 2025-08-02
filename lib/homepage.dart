import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class HomePage extends StatelessWidget {
  final User user;

  HomePage({required this.user});

  @override
  Widget build(BuildContext context) {
    String displayName = user.displayName ?? 'User';
    String? photoURL = user.photoURL;

    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              await GoogleSignIn().signOut();
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (photoURL != null)
              CircleAvatar(backgroundImage: NetworkImage(photoURL), radius: 50),
            SizedBox(height: 20),
            Text('Hi, $displayName!', style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}
