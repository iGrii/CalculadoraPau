import 'package:flutter/material.dart';

/// ================= BOTÓN NUMÉRICO =================
class BtnLight extends StatelessWidget {
  final String numero;
  final void Function(String) onClick;
  final int flex;

  const BtnLight({
    super.key,
    required this.numero,
    required this.onClick,
    this.flex = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => onClick(numero),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE6D9FF),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            numero,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w500,
              color: Color(0xFF4B2E83),
            ),
          ),
        ),
      ),
    );
  }
}

/// ================= BOTÓN OPERADOR / C =================
class BtnDark extends StatelessWidget {
  final String simbolo;
  final VoidCallback onClick;

  const BtnDark({
    super.key,
    required this.simbolo,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    final bool esClear = simbolo == 'C';

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: onClick,
          style: ElevatedButton.styleFrom(
            backgroundColor: esClear
                ? const Color(0xFFFFCDD2)
                : const Color(0xFFB39DDB),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            simbolo,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: esClear
                  ? const Color(0xFFC62828)
                  : const Color(0xFF311B92),
            ),
          ),
        ),
      ),
    );
  }
}

/// ================= BOTÓN IGUAL =================
class BtnTotal extends StatelessWidget {
  final String total;
  final VoidCallback onClick;

  const BtnTotal({
    super.key,
    required this.total,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: onClick,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF7E57C2),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            total,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}


