import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   List<dynamic> _data = [];

  @override
  void initState() {
    super.initState();
    _loadJsonData();
  }

  //function that will perform an operation in the future
  Future<void> _loadJsonData() async {
    try {
      final String response = await rootBundle.loadString('assets/message_data.json');
      final List<dynamic> data = json.decode(response);
      setState(() {
        _data = data;
      });
    } catch(e){
      print('Error loading JSON File: $e');
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages'),),

      body: _data.isEmpty? const Center(child: CircularProgressIndicator(),): 
      ListView.builder(
        itemCount: _data.length,
        itemBuilder: (context, index){
                    final item = _data[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
            child: ListTile(
              leading: Icon(Icons.mail_lock),
              trailing: Icon(Icons.arrow_forward_ios),
              title: Text(item['title']??'No Title',),
              subtitle: Text(item['subtitle']?? 'No Subtitle', maxLines: 2, overflow: TextOverflow.ellipsis,),
              onTap: (){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Tapped on: ${item['subtitle']}'),
                  duration: Duration(seconds: 3),
                  ),
                );
              },
            ),

          );


        }


      )
    );
  }
}
