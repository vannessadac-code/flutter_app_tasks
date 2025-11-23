import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _isLoading = false;

  // 🔹 Validar formato de correo
  bool _isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  // 🔹 Registrar usuario
  Future<void> _register() async {
    final email = _emailController.text.trim();
    final pass = _passwordController.text.trim();
    final confirm = _confirmController.text.trim();

    // 🔸 Validaciones básicas
    if (email.isEmpty || pass.isEmpty || confirm.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Completa todos los campos')));
      return;
    }
    if (!_isValidEmail(email)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Correo no válido')));
      return;
    }
    if (pass.length < 6) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('La contraseña debe tener al menos 6 caracteres')));
      return;
    }
    if (pass != confirm) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Las contraseñas no coinciden')));
      return;
    }

    setState(() => _isLoading = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: pass,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ Registro exitoso')),
      );

      Navigator.pop(context); // 🔹 Regresa al login
    } on FirebaseAuthException catch (e) {
      String errorMsg;
      switch (e.code) {
        case 'email-already-in-use':
          errorMsg = 'El correo ya está registrado.';
          break;
        case 'invalid-email':
          errorMsg = 'Correo no válido.';
          break;
        case 'weak
