import 'package:flutter/material.dart';

void main() {
  runApp(const NameApp());
}

class NameApp extends StatefulWidget {
  const NameApp({super.key});

  @override
  State<NameApp> createState() => _NameAppState();
}

class _NameAppState extends State<NameApp> {
  final TextEditingController controller = TextEditingController();
  String message = '';

  void greetUser() {
    setState(() {
      message = 'Hello, ${controller.text}!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Greeting App')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: 'Enter your name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: greetUser,
                child: const Text('Say Hello'),
              ),
              const SizedBox(height: 20),
              Text(
                message,
                style: const TextStyle(fontSize: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
