import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de registros',
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.blue,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const personaslista(),
    );
  }
}

class Persona {
  String nombre;
  String apellido;
  int edad;
  String genero;

  Persona({
    required this.nombre,
    required this.apellido,
    required this.edad,
    required this.genero,
  });
}

class personaslista extends StatefulWidget {
  const personaslista({super.key});

  @override
  State<personaslista> createState() => _personaslistaState();
}

class _personaslistaState extends State<personaslista> {
  final List<Persona> personas = [];
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidoController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _generoController = TextEditingController();

  void agregarRegistro() {
    String nombre = _nombreController.text.trim();
    String apellido = _apellidoController.text.trim();
    String edadText = _edadController.text.trim();
    String genero = _generoController.text.trim().toLowerCase();

    if (nombre.isEmpty ||
        apellido.isEmpty ||
        edadText.isEmpty ||
        genero.isEmpty) {
      _mostrarSnackBar('Debes completa todos los campos');
      return;
    }

    int? edad = int.tryParse(edadText);
    if (edad == null) {
      _mostrarSnackBar('Debes ingresar una edad valida');
      return;
    }

    if (genero != 'masculino' && genero != 'femenino' && genero != 'otro') {
      _mostrarSnackBar('Género invalido debes usar: Masculino o femenino');
      return;
    }

    setState(() {
      personas.add(
        Persona(
          nombre: nombre,
          apellido: apellido,
          edad: edad,
          genero: _generoController.text,
        ),
      );
      limpiarcampos();
    });

    _mostrarSnackBar('Registro agregado exitosamente');
  }

  void _mostrarSnackBar(String mensaje) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  void limpiarcampos() {
    _nombreController.clear();
    _apellidoController.clear();
    _edadController.clear();
    _generoController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro de Personas')),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    TextField(
                      controller: _nombreController,
                      decoration: InputDecoration(
                        labelText: 'Nombre',
                        hintText: 'Ingresa el nombre',
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        prefixIcon: const Icon(Icons.person),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _apellidoController,
                      decoration: InputDecoration(
                        labelText: 'Apellido',
                        hintText: 'Ingresa el apellido',
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        prefixIcon: const Icon(Icons.person_outline),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _edadController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Edad',
                        hintText: 'Ingresa la edad',
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        prefixIcon: const Icon(Icons.cake),
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: _generoController,
                      decoration: InputDecoration(
                        labelText: 'Género',
                        hintText: 'Ingresa el género',
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        prefixIcon: const Icon(Icons.wc),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: agregarRegistro,
                            icon: const Icon(Icons.save),
                            label: const Text('Registrar'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: limpiarcampos,
                            icon: const Icon(Icons.clear),
                            label: const Text('Limpiar'),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
