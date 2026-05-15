import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Home(),
    ),
  );
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  TextEditingController n1Controller = TextEditingController();
  TextEditingController n2Controller = TextEditingController();
  TextEditingController n3Controller = TextEditingController();
  TextEditingController n4Controller = TextEditingController();

  String resultado = "Digite as notas";

  void calcularMedia() {

    // VERIFICA CAMPOS VAZIOS
    if (n1Controller.text.isEmpty ||
        n2Controller.text.isEmpty ||
        n3Controller.text.isEmpty ||
        n4Controller.text.isEmpty) {

      setState(() {
        resultado = "Preencha todas as notas!";
      });

      return;
    }

    double n1 = double.parse(n1Controller.text);
    double n2 = double.parse(n2Controller.text);
    double n3 = double.parse(n3Controller.text);
    double n4 = double.parse(n4Controller.text);

    double media = (n1 + n2 + n3 + n4) / 4;

    setState(() {

      if (media >= 9) {
        resultado = "Aprovado MB";

      } else if (media >= 7) {
        resultado = "Aprovado B";

      } else if (media >= 5) {
        resultado = "Aprovado R";

      } else {
        resultado = "Insuficiente";
      }
    });
  }

  Widget campoNota(
      TextEditingController controller,
      String texto,
      ) {

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: TextField(
        controller: controller,

        keyboardType:
        const TextInputType.numberWithOptions(
          decimal: true,
        ),

        // NÃO PERMITE TEXTO
        inputFormatters: [
          FilteringTextInputFormatter.allow(
            RegExp(r'[0-9.]'),
          ),
        ],

        decoration: InputDecoration(
          labelText: texto,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Média dos Alunos"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            campoNota(n1Controller, "1º Bimestre"),
            campoNota(n2Controller, "2º Bimestre"),
            campoNota(n3Controller, "3º Bimestre"),
            campoNota(n4Controller, "4º Bimestre"),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularMedia,
              child: const Text("Calcular Média"),
            ),

            const SizedBox(height: 20),

            Text(
              resultado,
              style: const TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }
}