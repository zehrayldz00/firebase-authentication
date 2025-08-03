import 'package:firebase_authentication_example/screens/signup_signin/signin.dart';
import 'package:firebase_authentication_example/services/auth_service.dart';
import 'package:firebase_authentication_example/styles.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: SingleChildScrollView(
        //küçük ekranlarda kaydırılabilir olması için
        child: Padding(
          padding: SpacingStyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              /// Logo, Title, Subtitle
              Column(
                children: [
                  Image(height: 150, image: AssetImage('assets/brain.png')),
                  Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 30,
                      fontFamily: 'Muli',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 100),
              Column(
                children: [
                  TextField(
                    controller: _emailController,
                    style: TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      hintText: "Email",
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "Password",
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () async {
                      AuthService().signup(
                        email: _emailController.text,
                        password: _passwordController.text,
                        context: context,
                      );
                    },
                    child: const Text("Sign Up"),
                  ),
                  SizedBox(height: 30,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?", style: TextStyle(fontSize: 20, color: Colors.white),),
                      TextButton(
                          onPressed: (){
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (BuildContext context) => SigninScreen()));
                          }, 
                          child: Text("Sign in", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue),))
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
