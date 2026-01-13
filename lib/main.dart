import 'package:flutter/material.dart';
import 'package:flutter_application_1/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Elescano Solis',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5EEFF),
      ),
      home: const MyHomePage(title: 'Calculadora'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _ctrlDisplay = TextEditingController(text: "");

  double aux1 = 0;
  double aux2 = 0;
  String operacion = "";

  void setAux1(String op) {
    if (_ctrlDisplay.text.isEmpty) return;
    aux1 = double.parse(_ctrlDisplay.text);
    operacion = op;
    _ctrlDisplay.text = "";
  }

  void calcular() {
    if (_ctrlDisplay.text.isEmpty) return;
    aux2 = double.parse(_ctrlDisplay.text);

    double resultado = 0;

    switch (operacion) {
      case '+':
        resultado = aux1 + aux2;
        break;
      case '-':
        resultado = aux1 - aux2;
        break;
      case 'x':
        resultado = aux1 * aux2;
        break;
      case '/':
        resultado = aux2 != 0 ? aux1 / aux2 : 0;
        break;
    }

    _ctrlDisplay.text = resultado.toString();
  }

  void limpiar() {
    setState(() {
      _ctrlDisplay.text = "";
      aux1 = 0;
      aux2 = 0;
      operacion = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [

          /// ===== PANEL SUPERIOR =====
          Container(
            height: 260,
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: const BoxDecoration(
              color: Color(0xFFE6D9FF),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: TextField(
              controller: _ctrlDisplay,
              readOnly: true,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color(0xFF311B92),
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
              ),
            ),
          ),

          const SizedBox(height: 16),

          /// ===== BOTONES =====
          Expanded(
            child: Column(
              children: [

                /// 🔥 BOTÓN C OCUPA TODO
                fila([
                  Expanded(
                    flex: 4,
                    child: BtnDark(
                      simbolo: 'C',
                      onClick: limpiar,
                    ),
                  ),
                ]),

                fila([
                  BtnLight(numero: '7', onClick: (n) => _ctrlDisplay.text += n),
                  BtnLight(numero: '8', onClick: (n) => _ctrlDisplay.text += n),
                  BtnLight(numero: '9', onClick: (n) => _ctrlDisplay.text += n),
                  BtnDark(simbolo: '+', onClick: () => setAux1('+')),
                ]),

                fila([
                  BtnLight(numero: '4', onClick: (n) => _ctrlDisplay.text += n),
                  BtnLight(numero: '5', onClick: (n) => _ctrlDisplay.text += n),
                  BtnLight(numero: '6', onClick: (n) => _ctrlDisplay.text += n),
                  BtnDark(simbolo: '-', onClick: () => setAux1('-')),
                ]),

                fila([
                  BtnLight(numero: '1', onClick: (n) => _ctrlDisplay.text += n),
                  BtnLight(numero: '2', onClick: (n) => _ctrlDisplay.text += n),
                  BtnLight(numero: '3', onClick: (n) => _ctrlDisplay.text += n),
                  BtnDark(simbolo: 'x', onClick: () => setAux1('x')),
                ]),

                fila([
                  BtnDark(simbolo: '/', onClick: () => setAux1('/')),
                  BtnLight(numero: '0', onClick: (n) => _ctrlDisplay.text += n),
                  BtnDark(
                    simbolo: '.',
                    onClick: () {
                      if (!_ctrlDisplay.text.contains('.')) {
                        _ctrlDisplay.text += '.';
                      }
                    },
                  ),
                  BtnTotal(total: '=', onClick: calcular),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget fila(List<Widget> botones) {
    return Expanded(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: botones,
      ),
    );
  }
}

