import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(title: 'Valor do investimento', home: App()));
}

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  double valor = 0.0;
  double meses = 0.0;
  double taxaJ = 0.0;
  String? resultado;

  void simular() {
    double taxadecimal = taxaJ / 100;

    double montante = valor * (pow(1 + taxadecimal, meses) - 1) / taxadecimal;

    resultado = 'O total é ${montante.toStringAsFixed(2)}';
  }

  void alert(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Resultado"),
          content: Text(msg),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20.0,
            children: [
              Text(
                "Simulador de Investimentos",
                style: TextStyle(fontSize: 29.0),
              ),

              Text("Investimento mensal", style: TextStyle(fontSize: 16.0)),
              TextField(
                decoration: InputDecoration(labelText: "Digite o valor"),
                onChanged: (value) {
                  valor = double.parse(value);
                },
              ),

              Text("Número de mêses", style: TextStyle(fontSize: 16.0)),
              TextField(
                decoration: InputDecoration(
                  labelText: "Quants mêses deseja investir",
                ),
                onChanged: (value) {
                  meses = double.parse(value);
                },
              ),

              Text("Taxa de juros ao mês", style: TextStyle(fontSize: 16.0)),
              TextField(
                decoration: InputDecoration(
                  labelText: "Digite a taxa de juros",
                ),
                onChanged: (value) {
                  taxaJ = double.parse(value);
                },
              ),

              ElevatedButton(
                onPressed: () {
                  simular();
                  alert(context, "$resultado");
                },
                child: Text("Simular"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
