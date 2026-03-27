import 'package:flutter/material.dart';
import 'wiref2.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            color: Colors.purple[800],
            child: Center(
              child: Text(
                "Calculadora de bitola(mm2)",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),

          SizedBox(height: 50),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Produtos()),
            ),
            child: Text(
              "Entrar",
              style: TextStyle(color: Colors.white),
            ),
          ),

        ],
      ),
    );
  }
}