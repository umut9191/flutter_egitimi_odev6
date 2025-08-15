import 'package:flutter/material.dart';
import 'package:odev6/kitaplar.dart';

class DetaySayfa extends StatefulWidget {
  final Kitaplar kitap;
  const DetaySayfa({super.key, required this.kitap});

  @override
  State<DetaySayfa> createState() => _DetaySayfaState();
}

class _DetaySayfaState extends State<DetaySayfa> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.kitap.ad)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(
              "assets/images/${widget.kitap.resim}",
              width: 120,
              height: 180,
              fit: BoxFit.cover,
            ),
            Text(
              widget.kitap.yazar,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 50),
            ),
          ],
        ),
      ),
    );
  }
}
