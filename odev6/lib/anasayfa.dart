import 'package:flutter/material.dart';
import 'package:odev6/detay_sayfa.dart';
import 'package:odev6/kitaplar.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  Future<List<Kitaplar>> kitaplariYukle() async {
    var kitapListesi = <Kitaplar>[];

    var k1 = Kitaplar(
      id: 1,
      ad: "Suç ve Ceza",
      resim: "suc_ve_ceza.jpg",
      yazar: "Fyodor Dostoyevski",
    );
    var k2 = Kitaplar(
      id: 2,
      ad: "1984",
      resim: "1984.jpg",
      yazar: "George Orwell",
    );
    var k3 = Kitaplar(
      id: 3,
      ad: "Hayvan Çiftliği",
      resim: "hayvan_ciftligi.jpg",
      yazar: "George Orwell",
    );
    var k4 = Kitaplar(
      id: 4,
      ad: "Sefiller",
      resim: "sefiller.jpg",
      yazar: "Victor Hugo",
    );
    var k5 = Kitaplar(
      id: 5,
      ad: "Kürk Mantolu Madonna",
      resim: "kurk_mantolu_madonna.jpg",
      yazar: "Sabahattin Ali",
    );
    var k6 = Kitaplar(
      id: 6,
      ad: "Şeker Portakalı",
      resim: "seker_portakali.jpg",
      yazar: "Jose Mauro de Vasconcelos",
    );
    var k7 = Kitaplar(
      id: 7,
      ad: "Nutuk",
      resim: "nutuk.jpg",
      yazar: "Mustafa Kemal Atatürk",
    );

    kitapListesi.add(k1);
    kitapListesi.add(k2);
    kitapListesi.add(k3);
    kitapListesi.add(k4);
    kitapListesi.add(k5);
    kitapListesi.add(k6);
    kitapListesi.add(k7);

    return kitapListesi;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kitaplar")),
      body: FutureBuilder(
        future: kitaplariYukle(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            var kitaplarListesi = snapshot.data;
            return ListView.builder(
              itemCount: kitaplarListesi!.length,
              itemBuilder: (context, indexs) {
                var kitap = kitaplarListesi[indexs];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetaySayfa(kitap: kitap),
                      ),
                    );
                  },
                  child: Card(
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: 128,
                            height: 128,
                            child: Image.asset("assets/images/${kitap.resim}"),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(kitap.ad),
                            SizedBox(height: 8),
                            Text(kitap.yazar, style: TextStyle(fontSize: 12)),
                            SizedBox(height: 16),
                          ],
                        ),
                        Spacer(),
                        Icon(Icons.keyboard_arrow_right),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(child: const Text("Veri Yok"));
          }
        },
      ),
    );
  }
}
