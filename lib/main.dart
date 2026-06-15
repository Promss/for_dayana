import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: LovePage()),
  );
}

class LovePage extends StatelessWidget {
  const LovePage({super.key});

  Future<void> openSong() async {
    final url = Uri.parse('https://www.youtube.com/watch?v=0wPhbmeNSOs');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Не удалось открыть ссылку');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFD6E7), Color(0xFFFFF0F5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('❤️', style: TextStyle(fontSize: 100)),

                  const SizedBox(height: 20),

                  const Text(
                    'Для Даяны',
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Я люблю тебя ❤️',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.w600),
                  ),

                  const SizedBox(height: 20),

                  const SizedBox(
                    width: 700,
                    child: Text(
                      'Спасибо за твою заботу, поддержку и улыбку. '
                      'Ты делаешь мою жизнь счастливее каждый день. '
                      'Я очень ценю каждое мгновение рядом с тобой ❤️',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20, height: 1.6),
                    ),
                  ),

                  const SizedBox(height: 40),

                  FilledButton.icon(
                    onPressed: openSong,
                    icon: const Icon(Icons.music_note),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Text('Песня ❤️😂', style: TextStyle(fontSize: 18)),
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
