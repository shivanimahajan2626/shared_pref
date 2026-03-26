import 'package:flutter/material.dart';
import 'package:shared_pref/main.dart';
import 'package:shared_pref/screens/loginscreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HomeScreen"),
      ),
      body: Center(
        child: ElevatedButton(onPressed: () async{

          var sharedPref = await SharedPreferences.getInstance();

          sharedPref.setBool(SplashScreenState.KEYLOGIN, false);

          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context) => LoginScreen(),));
        },
            child: const Text("Logout")),
      ),
    );
  }
}
