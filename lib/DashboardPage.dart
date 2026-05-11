import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {

  // DashboardPage({required this.username});
  @override
  Widget build(BuildContext context) {
      final username = (ModalRoute.of(context)!.settings.arguments as Map)['username'] as String;
      final password = (ModalRoute.of(context)!.settings.arguments as Map)['password'] as String;
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        // automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column( 
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Hallo, $username! Selamat datang di Dashboard."),
            Text("Password : $password"),
            ElevatedButton(
              child: Text('Kembali ke Home'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}