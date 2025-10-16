import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_practica_2/models/pokemon.dart';


void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: inicio(),
    );
  }
}

class inicio extends StatefulWidget {
  const inicio({
    super.key,
  });

  @override
  State<inicio> createState() => _inicioState();
}

class _inicioState extends State<inicio> {
  Pokemon? pokemon;
  int pokemonId = 0;


  @override
  void initState() {
    super.initState();
    getPokemon();
  }

  // main.dart -> Corregido

Future<void> getPokemon() async {
  pokemonId++;
  // Cambiamos la coma por punto y coma
  final response = await Dio().get('https://pokeapi.co/api/v2/pokemon/$pokemonId');
  pokemon = Pokemon.fromJson(response.data);
  setState(() {});
}

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('App pokemon ID: $pokemonId'),
      ),
      body: Center(
        child: Column(
          children: [
            Text(pokemon?.name ??'No data'),
            if (pokemon != null)
              Image.network(pokemon!.sprites.frontDefault)
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          getPokemon();
        },
        child: const Icon(Icons.navigate_next),
      ),
    );
  }
}