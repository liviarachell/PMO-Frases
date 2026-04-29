import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFE91E63),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE91E63),
          primary: const Color(0xFFE91E63),
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Color(0xFFE91E63),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final Random _random = Random();

  static const Color _rosaForte = Color(0xFFE91E63);
  static const Color _rosaClaro = Color(0xFFFCE4EC);
  static const Color _cinza = Color(0xFF888888);

  final List<String> _frases = [
    "O sucesso é a soma de pequenos esforços repetidos dia após dia.",
    "A melhor coisa que você pode fazer é amar e ser amado de volta.",
    "Não importa o que aconteça amanhã, hoje você me fez feliz.",
    "Você deve ser corajoso o suficiente para escolher o amor, mesmo quando ele assusta.",
    "Amar não é perfeito. É insistir, mesmo quando tudo fica difícil.",
    "Às vezes, o amor da sua vida aparece quando você menos espera.",
    "Você não encontra alguém perfeito. Você aprende a amar alguém de forma perfeita.",
    "Amar é escolher a mesma pessoa todos os dias, mesmo quando seria mais fácil desistir.",
    "O amor verdadeiro não te prende. Ele te transforma.",
    "Algumas histórias de amor não são longas… mas são intensas o suficiente pra durar pra sempre."
  ];

  void _sortear() {
    final int indice = _random.nextInt(_frases.length);
    final String frase = _frases[indice];
    _mostrarResultado(frase);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _rosaClaro,
      appBar: AppBar(
        title: const Text('Frases Motivacionais'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Image.network(
                'https://img.criativodahora.com.br/homologacao/thumbs/2026/01/05/019b903c-876f-725d-8fd2-8507ddf9ffe7.jpg',
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 160,
                    color: Colors.pink[100],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 160,
                    color: Colors.pink[100],
                    child: const Icon(Icons.broken_image, size: 48, color: Colors.pink),
                  );
                },
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Clique no botão para gerar uma frase motivacional',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: _cinza),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _sortear,
              icon: const Icon(Icons.auto_awesome),
              label: const Text(
                'GERAR FRASE',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _rosaForte,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _mostrarResultado(String resultado) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: _rosaClaro,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text('✨', style: TextStyle(fontSize: 40)),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Sua frase:',
                style: TextStyle(fontSize: 14, color: _cinza),
              ),
              const SizedBox(height: 8),
              Text(
                resultado,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _rosaForte,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Future.delayed(const Duration(milliseconds: 200), _sortear);
              },
              child: const Text('Outra', style: TextStyle(color: _rosaForte)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext),
              style: ElevatedButton.styleFrom(
                backgroundColor: _rosaForte,
                foregroundColor: Colors.white,
              ),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}