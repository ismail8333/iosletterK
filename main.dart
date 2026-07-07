import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'IOS letter K'),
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
  Color clr2 = Colors.black;

  String ini = '';

  void changeToRed() {
    clr2 = Colors.red;
    setState(() {

    });
  }

  void changeToBlue() {
    clr2 = Colors.blue;
    setState(() {});
  }

  void changeToGreen() {
    clr2 = Colors.green;
    setState(() {

    });
  }

  void changeToYellow() {
    clr2 = Colors.yellow;
    setState(() {

    });
  }

  void initialsON() {
    ini = 'IS';
    setState(() {});
  }

  void initialsOFF() {
    ini = '';
    setState(() {});
  }


  Row c1({double n = 11}) {
    return Row(children: [
      SizedBox(width: 20,),
      Container(width: 20, height: 20, color: clr2, child: Text(ini),),
      SizedBox(width: 20 * n,),
      Container(width: 20, height: 20, color: clr2, child: Text(ini),),
    ],);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(children: [
        SizedBox(height: 20 * 5,),
        c1(),
        c1(n: 10),
        c1(n: 9),
        c1(n: 8),
        c1(n: 7),
        c1(n: 6),
        c1(n: 5),
        c1(n: 4),
        c1(n: 3),
        c1(n: 2),
        c1(n: 1),
        c1(n: 0),
        c1(n: 0),
        c1(n: 1),
        c1(n: 2),
        c1(n: 3),
        c1(n: 4),
        c1(n: 5),
        c1(n: 6),
        c1(n: 7),
        c1(n: 8),
        c1(n: 9),
        c1(n: 10),
        c1(),
        SizedBox(height: 20 * 2),
        Row(children: [
          OutlinedButton(onPressed: () {
            changeToRed();
          }, child: Text('Red')),
          OutlinedButton(onPressed: () {
            changeToBlue();
          }, child: Text('Blue')),
          OutlinedButton(onPressed: () {
            changeToGreen();
          }, child: Text('Green')),
          OutlinedButton(onPressed: () {
            changeToYellow();
          }, child: Text('Yellow')),
        ],),
        Row(children: [
          OutlinedButton(onPressed: () {
            initialsON();
          }, child: Text('Initials ON')),
          OutlinedButton(onPressed: () {
            initialsOFF();
          }, child: Text('Initials OFF')),


        ],),
      ],),

    );
  }
}
