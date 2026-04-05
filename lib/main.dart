import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginPage extends StatelessWidget {
  // controllers (for getting input)
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  LoginPage({super.key});

  void login(BuildContext context) {
    if (email.text == "" || password.text == "") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Fill all fields")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("mana kag log in")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login Page"),
        backgroundColor: Colors.blue,
        elevation: 5,
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            SizedBox(height: 150 , width: 200,),
            

            // Email
            TextField(
              controller: email,
              decoration: InputDecoration(
                labelText: "Email",
                hintText: "Enter email",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Password
            TextField(
              controller: password,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                hintText: "Enter password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Button
            ElevatedButton(
              onPressed: () {
                login(context);
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}