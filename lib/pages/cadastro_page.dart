import 'package:flutter/material.dart';
import 'dados_page.dart';
import '../widgets/campo_texto.dart';

class CadastroPage extends StatefulWidget {
  const CadastroPage({super.key});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController telefoneController = TextEditingController();

  void enviarDados() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DadosPage(
          nome: nomeController.text,
          email: emailController.text,
          telefone: telefoneController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CampoTexto(
              controller: nomeController,
              label: "Nome",
            ),
            CampoTexto(
              controller: emailController,
              label: "E-mail",
            ),
            CampoTexto(
              controller: telefoneController,
              label: "Telefone",
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: enviarDados,
              child: const Text("Enviar"),
            )
          ],
        ),
      ),
    );
  }
}