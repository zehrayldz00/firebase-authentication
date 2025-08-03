import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_authentication_example/styles.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: SpacingStyle.paddingWithAppBarHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Hello", style: TextStyle(color: Colors.lightBlue)),
            SizedBox(height: 10),
            Text(
              FirebaseAuth.instance.currentUser!.email!.toString(),
              style: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await AuthService().signout(context: context);
              },
              child: Text("Sign Out"),
            ),
          ],
        ),
      ),
    );
  }
}
