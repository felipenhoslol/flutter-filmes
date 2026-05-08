import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo de Filmes',
      theme: ThemeData(
        fontFamily: 'Courier', // Fonte monoespaçada para estilo retrô
        primarySwatch: Colors.blue,
      ),
      home: const FilmesHomePage(),
    );
  }
}

class FilmesHomePage extends StatefulWidget {
  const FilmesHomePage({super.key});

  @override
  State<FilmesHomePage> createState() => _FilmesHomePageState();
}

class _FilmesHomePageState extends State<FilmesHomePage> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _filmes = [];
  Color _backgroundColor = const Color(0xFFC0C0C0); // Cinza clássico Windows 95 / HTML

  void _adicionarFilme() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _filmes.add(_controller.text);
        _controller.clear();
      });
    }
  }

  void _removerFilme(int index) {
    setState(() {
      _filmes.removeAt(index);
    });
  }

  void _alterarCorFundo() {
    setState(() {
      // Cores vibrantes "web safe" dos anos 2000
      List<Color> retroColors = [
        const Color(0xFFC0C0C0), // Cinza
        const Color(0xFF00FFFF), // Ciano
        const Color(0xFFFF00FF), // Magenta
        const Color(0xFFFFFF00), // Amarelo
        const Color(0xFF00FF00), // Verde Limão
        const Color(0xFF008080), // Teal
        const Color(0xFFFF9900), // Laranja antigo
      ];
      _backgroundColor = retroColors[Random().nextInt(retroColors.length)];
    });
  }

  void _verDetalhes(String filme) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetalhesFilmePage(nomeFilme: filme),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        title: const Text(
          '~* Catálogo de Filmes *~',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 2.0,
          ),
        ),
        backgroundColor: const Color(0xFF000080), // Azul Marinho clássico
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '<H1> Bem-vindo(a)! </H1>',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Divider(color: Colors.black, thickness: 2),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    decoration: const InputDecoration(
                      labelText: 'Nome do filme',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(color: Colors.black, width: 2),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(color: Colors.black, width: 2),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: BorderSide(color: Colors.blue, width: 2),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  onPressed: _adicionarFilme,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: const Color(0xFFC0C0C0),
                    foregroundColor: Colors.black,
                    side: const BorderSide(color: Colors.black, width: 2),
                    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                  ),
                  child: const Text('Adicionar', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 2),
                  color: Colors.white,
                ),
                child: ListView.separated(
                  itemCount: _filmes.length,
                  separatorBuilder: (context, index) => const Divider(color: Colors.grey, height: 1),
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: InkWell(
                        onTap: () => _verDetalhes(_filmes[index]),
                        child: Text(
                          _filmes[index],
                          style: const TextStyle(
                            color: Colors.blue, // Cor clássica de link
                            decoration: TextDecoration.underline, // Sublinhado de link
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      trailing: OutlinedButton(
                        onPressed: () => _removerFilme(index),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: const Color(0xFFC0C0C0),
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.black, width: 2),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                        child: const Text('[X]', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Divider(color: Colors.black, thickness: 2),
            OutlinedButton(
              onPressed: _alterarCorFundo,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFC0C0C0),
                foregroundColor: Colors.black,
                side: const BorderSide(color: Colors.black, width: 2),
                shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: const Text('*** Alterar Cor de Fundo ***', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class DetalhesFilmePage extends StatelessWidget {
  final String nomeFilme;

  const DetalhesFilmePage({super.key, required this.nomeFilme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF000000), // Fundo preto para visual hacker/retro
      appBar: AppBar(
        title: const Text(
          'Detalhes',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF000080),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF00FF00), width: 4), // Borda verde neon
            color: Colors.black,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                '::: ATENÇÃO :::',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Você clicou no link:',
                style: TextStyle(fontSize: 18, color: Color(0xFF00FF00)), // Texto verde neon
              ),
              const SizedBox(height: 10),
              Text(
                nomeFilme,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow,
                  decoration: TextDecoration.underline,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              const Text(
                '<img src="em_construcao.gif" alt="Página em construção" />',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 30),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xFFC0C0C0),
                  foregroundColor: Colors.black,
                  side: const BorderSide(color: Colors.black, width: 2),
                  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: const Text('<< VOLTAR', style: TextStyle(fontWeight: FontWeight.bold)),
              )
            ],
          ),
        ),
      ),
    );
  }
}
