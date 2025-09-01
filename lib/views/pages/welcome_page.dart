import 'package:flutter/material.dart';
import 'package:learning/views/pages/login_page.dart';
import 'package:learning/views/pages/onboarding_page.dart';
import 'package:learning/views/widget_tree.dart';
import 'package:lottie/lottie.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset('assets/lotties/welcome.json',height: 400.0),
                SizedBox(height:80,),
                FittedBox(
                  child: Text('Flutter Mapp',style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 100.0,
                    letterSpacing: 50.0,
                  ),),
                ),
                SizedBox(height:40,),
                FilledButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => OnboardingPage()),
                    );
                  },
                  style: FilledButton.styleFrom(
                    minimumSize: Size(double.infinity,60)
                  ),
                  child: Text('Get Started'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage(title: 'Login',)),
                    );
                  },
                  style: TextButton.styleFrom(
                      minimumSize: Size(double.infinity,60)
                  ),
                  child: Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
