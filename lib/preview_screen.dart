import 'package:flutter/material.dart';

class PreviewScreen extends StatelessWidget {

  final String text;
  final double fontSize;

  const PreviewScreen({
    super.key,
    required this.text,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Preview"),
      ),
      body: Column(
        children: [

          Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    text,
                    style: TextStyle(fontSize: fontSize),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ),

          Padding(
            padding: const EdgeInsets.only(bottom: 50.0, top: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(onPressed: (){
                  Navigator.pop(context, 'ok');
                },
                  child: const Text("OK"),
                ),

                const SizedBox(width: 20),

                OutlinedButton(
                  onPressed: (){
                    Navigator.pop(context, 'cancel');
                  },
                    child: const Text("Cancel"),
                ),
              ],
            ),
          ),
        ],
      ),

    );
  }

}
