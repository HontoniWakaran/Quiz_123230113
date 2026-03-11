import 'package:flutter/material.dart';
import 'movie_list_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final String correctID = "123";

  void login() {
    if (usernameController.text == correctID &&
        passwordController.text == correctID) {

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Login Berhasil"))
          );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Login Gagal"))
      );
    }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MovieListPage()),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: usernameController,
              decoration: const InputDecoration(labelText: "Username"),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Password"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: login,
              child: const Text("Login"),
            )

          ],
        ),
      ),
    );
  }
}