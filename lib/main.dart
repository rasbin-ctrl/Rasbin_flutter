import 'package:flutter/material.dart';
import 'package:flutter_application_list_app_json/home_page.dart';
void main() => runApp(MyApp());

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   
    return MaterialApp(

      title: 'My Json File Data APP',

      home: HomePage(),

      theme: ThemeData.light(),
    );
  }
}

