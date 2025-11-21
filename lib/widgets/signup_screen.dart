import 'package:flutter/material.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    "https://upload.wikimedia.org/wikipedia/commons/thumb/4/44/Google-flutter-logo.svg/1024px-Google-flutter-logo.svg.png",
                    width: 150,
                  ),
                ),
                const SizedBox(height: 24),
                const Text("Ім'я", style: TextStyle(fontWeight: FontWeight.bold)),
                const TextField(
                  decoration: InputDecoration(
                    hintText: "Введіть ім'я",
                  ),
                ),
                const SizedBox(height: 12),
                const Text("Email", style: TextStyle(fontWeight: FontWeight.bold)),
                const TextField(
                  decoration: InputDecoration(
                    hintText: "Введіть email",
                  ),
                ),
                const SizedBox(height: 12),
                const Text("Пароль", style: TextStyle(fontWeight: FontWeight.bold)),
                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    hintText: "Введіть пароль",
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => const AlertDialog(
                          title: Text('Повідомлення'),
                          content: Text("Ви зареєструвалися"),
                        ),
                      );
                    },
                    child: const Text("Реєстрація"),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Назад"),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
