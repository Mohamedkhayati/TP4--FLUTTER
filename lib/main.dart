import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'screens/book_list_screen.dart';
import 'pizza.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => MyHomePage(),
        '/books': (context) => BookListScreen(),
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String pizzaString = '';
  String documentsPath = '';
  String tempPath = '';
  String databasesPath = '';

  @override
  void initState() {
    super.initState();
    getPaths();
    readJsonFile();
  }

  Future<void> getPaths() async {
    final docDir = await getApplicationDocumentsDirectory();
    final tempDir = await getTemporaryDirectory();
    final dbDir = await getDatabasesPath();
    setState(() {
      documentsPath = docDir.path;
      tempPath = tempDir.path;
      databasesPath = '$dbDir/scol.db';
    });
  }

  Future<void> readJsonFile() async {
    String myString = await DefaultAssetBundle.of(context).loadString('assets/pizzalist.json');
    List myMap = jsonDecode(myString);
    List<Pizza> myPizzas = myMap.map((dynamic pizza) => Pizza.fromJson(pizza)).toList();
    setState(() {
      pizzaString = myPizzas.map((pizza) => '${pizza.pizzaName}: ${pizza.price}€').join('\n');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('JSON & Paths')),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text('Pizza List:\n$pizzaString', style: TextStyle(fontSize: 16.0)),
            Text('Documents Path: $documentsPath', style: TextStyle(fontSize: 16.0)),
            Text('Temp Path: $tempPath', style: TextStyle(fontSize: 16.0)),
            Text('Database Path: $databasesPath', style: TextStyle(fontSize: 16.0)),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/books');
              },
              child: Text('View Books'),
            ),
          ],
        ),
      ),
    );
  }
}