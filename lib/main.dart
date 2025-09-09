import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter',
      home: const ProbandoPage(),
    );
  }
}

class ProbandoPage extends StatefulWidget {
  const ProbandoPage({super.key});
  @override
  State<ProbandoPage> createState() => _ProbandoPageState();
}

class _ProbandoPageState extends State<ProbandoPage> {
  String _textoEjemplo = 'Descripcion'; // tvTextoEjemplo
  String _textoAux = 'TextView';

  Timer? _timerDown; // 10 -> 0
  Timer? _timerUp;   // 0 -> 10

  void _iniciarHilosSimples() {
    // Si ya están corriendo, no iniciar de nuevo
    _timerDown?.cancel();
    _timerUp?.cancel();

    int iDown = 10;
    int iUp = 0;

    // Thread 1: 10 -> 0
    _timerDown = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        _textoEjemplo = 'Contador: $iDown';
      });
      if (iDown == 0) {
        t.cancel();
        setState(() {
          _textoEjemplo = 'Proceso de hilo finalizado';
        });
      } else {
        iDown--;
      }
    });

    // "Thread" 2: 0 -> 10
    _timerUp = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        _textoAux = 'Contador: $iUp';
      });
      if (iUp == 10) {
        t.cancel();
        setState(() {
          _textoAux = 'Proceso de hilo finalizado';
        });
      } else {
        iUp++;
      }
    });
  }

  @override
  void dispose() {
    _timerDown?.cancel();
    _timerUp?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/splash.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Thread Example',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 310,
                    height: 358,
                    child: Image.asset(
                      'assets/images/terraneitor.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // tvTextoEjemplo
                  Text(
                    _textoEjemplo,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w300,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Botón gradiente (igual a btn_cambiar.xml)
                  GradientButton(
                    text: 'Button',
                    onTap: _iniciarHilosSimples,
                  ),
                  const SizedBox(height: 10),

                  // Botón simple (sin lógica extra por ahora)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Button'),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // tvTextoAuxiliar
                  Text(
                    _textoAux,
                    style: const TextStyle(
                      fontSize: 25,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const GradientButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              colors: [Colors.black, Colors.white],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            text,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
