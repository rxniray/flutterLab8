import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        // стрілка назад
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            // поле імені
            const TextField(
              decoration: InputDecoration(
                labelText: 'Your Name',
              ),
            ),
            const SizedBox(height: 20),

            // логін
            const TextField(
              decoration: InputDecoration(
                labelText: 'Login',
              ),
            ),
            const SizedBox(height: 20),

            // пароль
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
              ),
            ),
            const SizedBox(height: 30),

            // sign up
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext ctx) {
                    return const AlertDialog(
                      title: Text('Success!'),
                      content: Text("You have been registered."),
                    );
                  },
                );
              },
              child: const Text('Sign Up'),
            ),
            const SizedBox(height: 10),

            // повернення назад
            OutlinedButton(
              onPressed: () => {
                Navigator.pop(context) // закриває поточний екран
              },
              // 'style' видалено - тепер в темі
              child: const Text('Back to Login'),
            ),
          ],
        ),
      ),
    );
  }
}