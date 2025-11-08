import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const ProfileScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _usernameController = TextEditingController();
  String? _validationMessage;

  void _validateUsername() {
    setState(() {
      if (_usernameController.text.trim().isEmpty) {
        _validationMessage = "Username cannot be empty!";
      } else {
        _validationMessage = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Screen"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile picture
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.teal,
                child: Icon(
                  Icons.person,
                  size: 60,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              // RichText for name and email
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: "Hammad Khan\n",
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    TextSpan(
                      text: "hammad@example.com",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Row with two buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text("Follow"),
                  ),
                  const SizedBox(width: 15),
                  TextButton(
                    onPressed: () {},
                    child: const Text("Message"),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Description container
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Hi! I'm Hammad, a Flutter developer passionate about creating beautiful and functional mobile applications.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 25),

              // TextField for username editing
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Edit Username",
                  border: const OutlineInputBorder(),
                  errorText: _validationMessage,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _validateUsername,
                child: const Text("Validate Username"),
              ),

              const SizedBox(height: 30),

              // Orientation info
              Text(
                "Current Orientation: ${orientation == Orientation.portrait ? "Portrait" : "Landscape"}",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.blue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
