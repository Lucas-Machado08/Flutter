import 'package:flutter/material.dart';
import './tela_home.dart';

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmarSenhaController = TextEditingController();
  
  String mensagem = '';
  Color corMensagem = Colors.red;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastro'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Icon(
                Icons.person_add,
                size: 80,
                color: Colors.green,
              ),
              const SizedBox(height: 10),
              const Text(
                'Criar Conta',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              
              TextField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 15),
              
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 15),
              
              TextField(
                controller: _senhaController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Senha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 15),
              
              TextField(
                controller: _confirmarSenhaController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirmar Senha',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock_outline),
                ),
              ),
              const SizedBox(height: 20),
              
              Text(
                mensagem,
                style: TextStyle(
                  color: corMensagem,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  setState(() {
                    if (_nomeController.text.isEmpty) {
                      corMensagem = Colors.red;
                      mensagem = "Digite seu nome";
                    } else if (_emailController.text.isEmpty) {
                      corMensagem = Colors.red;
                      mensagem = "Digite seu email";
                    } else if (!_emailController.text.contains('@')) {
                      corMensagem = Colors.red;
                      mensagem = "Digite um email válido";
                    } else if (_senhaController.text.isEmpty) {
                      corMensagem = Colors.red;
                      mensagem = "Digite sua senha";
                    } else if (_senhaController.text.length < 6) {
                      corMensagem = Colors.red;
                      mensagem = "A senha precisa ter pelo menos 6 caracteres";
                    } else if (_confirmarSenhaController.text != _senhaController.text) {
                      corMensagem = Colors.red;
                      mensagem = "As senhas não são iguais";
                    } else {
                      corMensagem = Colors.green;
                      mensagem = "Cadastro realizado com sucesso!";
                      
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const TelaHome()),
                      );
                    }
                  });
                },
                child: const Text('Cadastrar'),
              ),
              const SizedBox(height: 10),
              
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Voltar para Login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}