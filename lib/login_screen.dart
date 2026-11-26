import 'package:flutter/material.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            children: [
              const SizedBox(height: 70),

              // Facebook Logo
              Image.asset(
                "assets/Facebook_Logo.png",
                width: 70,
              ),

              const SizedBox(height: 60),

              // Email
              TextField(
                decoration: InputDecoration(
                  hintText: "Mobile Number or Email Address",
                  filled: true,
                  fillColor: const Color(0xffF2F3F5),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Password
              TextField(
                obscureText: true,

                decoration: InputDecoration(
                  hintText: "Password",

                  suffixIcon: const Icon(Icons.visibility_off),

                  filled: true,
                  fillColor: const Color(0xffF2F3F5),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // Login Button
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1877F2),
                    foregroundColor: Colors.white,
                  ),

                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },

                  child: const Text(
                    "Login",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {},

                child: const Text(
                  "Forgotten Password ?",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xff1877F2),
                    side: const BorderSide(
                      color: Color(0xff1877F2),
                    ),
                  ),

                  onPressed: () {},

                  child: const Text("Create Account"),
                ),
              ),

              const SizedBox(height: 20),

              Image.asset(
                "assets/Meta_Logo.png",
                width: 80,
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}