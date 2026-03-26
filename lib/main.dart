import 'package:flutter/material.dart';
import 'screens/lista_produtos.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lista de Produtos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 26, 171, 255),
        ),
        useMaterial3: true,
      ),
      home: const ListaProdutosScreen(),
    );
  }
}