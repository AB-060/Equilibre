import 'package:flutter/material.dart';
import 'dart:math';
void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.indigo,
        appBar: AppBar(
          title: const Text(
            "Equilibre",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blue,
        ),
        body: const ImageWidget(),
      ),
    ),
  );
}

class ImageWidget extends StatefulWidget {
  const ImageWidget({super.key});

  @override
  State<ImageWidget> createState() => _ImageWidgetState();
}

class _ImageWidgetState extends State<ImageWidget> {
  int gaucheImage=1;
  int droitImage=2;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text(
          gaucheImage==droitImage ? "Bravo":"Cklic sur une image",
          style: TextStyle(
            color: Colors.white,
            fontSize: 40,
          ),
        ),
        Row(
          children: [
            Expanded(
                child: TextButton(
                    onPressed:(){
                      setState(() {
                        gaucheImage=Random().nextInt(8)+1;
                      });
                    },
                    child:Image.asset(
                      "images/image-$gaucheImage.png",
                    )
                )
            ),
            Expanded(
                child: TextButton(
                    onPressed: (){
                      setState(() {
                        droitImage=Random().nextInt(8)+1;
                      });
                    },
                    child: Image.asset(
                      "images/image-$droitImage.png",
                    ))
            ),
          ],
        ),
      ],
    );
  }
}
