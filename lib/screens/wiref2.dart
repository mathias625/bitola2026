import 'package:flutter/material.dart';

class Produtos extends StatefulWidget {
  const Produtos({super.key});

  @override
  State<Produtos> createState() => _ProdutosState();
}

class _ProdutosState extends State<Produtos> {

  double distancia = 0.0;
  double corrente = 0.0;

  double bitola127() {
    return (distancia * corrente) / 127;
  }

  double bitola220() {
    return (distancia * corrente) / 220;
  }

  void resultado() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text("Resultado"),
        content: Text(
          "127V: ${bitola127().toStringAsFixed(2)} mm²\n"
          "220V: ${bitola220().toStringAsFixed(2)} mm²"
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[100],
      body: Padding(
        padding: EdgeInsets.all(18),
        child: Column(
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

            SizedBox(height: 20),

            Text("Elétrica residencial cabos de cobre:"),

            SizedBox(height: 20),

            Text("Distância em metros:"),
            SizedBox(height: 8),
            TextField(
              onChanged: (v) => distancia = double.parse(v),
              decoration: InputDecoration(
                hintText: "Digite a distância",
                filled: true,
                fillColor: Colors.grey[300],
              ),
            ),

            SizedBox(height: 20),

            Text("Corrente:"),
            SizedBox(height: 8),
            TextField(
              onChanged: (v) => corrente = double.parse(v),
              decoration: InputDecoration(
                hintText: "Digite a corrente em amperes",
                filled: true,
                fillColor: Colors.grey[300],
              ),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
              ),
              onPressed: () {
                setState(() {});
                resultado();
              },
              child: Text(
                "Calcular",
                style: TextStyle(color: Colors.white),
              ),
            ),

            SizedBox(height: 30),

            Text(
              "A bitola recomendada para Tensão 127V é: ${bitola127().toStringAsFixed(2)}"
            ),

            SizedBox(height: 20),

            Text(
              "A bitola recomendada para Tensão 220V é: ${bitola220().toStringAsFixed(2)}"
            ),

            SizedBox(height: 20),

      
      
          ],
        ),
      ),
    );
  }
}