import 'package:flutter/material.dart';

class InputDemo extends StatefulWidget {
  const InputDemo({super.key});

  @override
  State<InputDemo> createState() => _InputDemoState();
}

class _InputDemoState extends State<InputDemo> {
  String message = '';
  TextEditingController tcName = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SUP BRO APP', style: TextStyle(fontFamily: 'IndieFlower')),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter sup bro',
                prefixIcon: Icon(Icons.star),
                suffixIcon: IconButton(
                  onPressed: tcName.clear,
                  icon: Icon(Icons.clear),
                ),
              ),
              controller: tcName,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                message = tcName.text;
              });
            },
            child: Text('OK'),
          ),
          SizedBox(height: 16),
          Text(message, style: TextStyle(fontFamily: 'IndieFlower')),
        ],
      ),
    );
  }
}
