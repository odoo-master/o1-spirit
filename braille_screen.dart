import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart'; // pubspec.yaml'a ekle: vibration

class BrailleScreen extends StatefulWidget {
  @override
  _BrailleScreenState createState() => _BrailleScreenState();
}

class _BrailleScreenState extends State<BrailleScreen> {
  // Örnek veri
  String currentBrailleChar = "1245"; // Örnek bir harf kodu
  List<bool> activeDots = [true, true, false, true, true, false]; // 1,2,4,5 aktif
  
  // Titreşim kontrolü (Sürekli tetiklenmeyi önlemek için)
  int? lastVibratedIndex;

  void _handleTouch(int dotIndex) {
    // Eğer parmak yeni bir noktanın üzerindeyse ve o nokta aktifse titret
    if (lastVibratedIndex != dotIndex) {
      if (activeDots[dotIndex]) {
        Vibration.vibrate(duration: 60); // Senin koddaki 60ms
        print("Titreşim: Nokta $dotIndex");
      }
      lastVibratedIndex = dotIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("OKU & HİSSET"), backgroundColor: Colors.grey[900]),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              // Grid Yapısı
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(), // Kaydırmayı kapat, sadece dokunma
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 Sütun
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1.0,
                ),
                itemCount: 6,
                itemBuilder: (context, index) {
                // Önceki kodunun içindeki build methodu:
// String currentBrailleText = QuranBrailleService.convertArabicToBraille("بسم الله");
// String currentRef = currentBrailleText[currentIndex];

// Harfi noktalara çevir
List<bool> activeDots = QuranBrailleService.getBrailleDots(currentRef);

// GridView içinde kullanım:
// ...
itemBuilder: (context, index) {
    // Flutter GridView soldan sağa, yukarıdan aşağı doldurur.
    // Ancak Braille sütun mantığı: Sol Sütun (1,2,3), Sağ Sütun (4,5,6)
    
    // GridView indexleri (2 sütunlu):
    // 0 (Sol Üst) | 1 (Sağ Üst)
    // 2 (Sol Orta)| 3 (Sağ Orta)
    // 4 (Sol Alt) | 5 (Sağ Alt)
    
    // Bizim Braille Nokta Listemiz (activeDots):
    // [Nokta1, Nokta2, Nokta3, Nokta4, Nokta5, Nokta6]
    
    // Grid indexini, Braille nokta indexine eşlememiz lazım:
    // Grid 0 -> Nokta 1 (Index 0)
    // Grid 1 -> Nokta 4 (Index 3)
    // Grid 2 -> Nokta 2 (Index 1)
    // Grid 3 -> Nokta 5 (Index 4)
    // Grid 4 -> Nokta 3 (Index 2)
    // Grid 5 -> Nokta 6 (Index 5)
    
    final gridToBrailleMap = [0, 3, 1, 4, 2, 5];
    int dotIndex = gridToBrailleMap[index];
    
    bool isActive = activeDots[dotIndex];
    
    // ... gerisi aynı (titreşim kodu)
}
                  );
                },
              ),
            ),
          ),
          // Alt Kontroller (Önceki / Sonraki)
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavButton("ÖNCEKİ", Icons.chevron_left),
                _buildNavButton("SONRAKİ", Icons.chevron_right),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildNavButton(String text, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {}, 
      icon: Icon(icon, size: 40, color: Colors.amber),
      label: Text(text, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[800],
        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      ),
    );
  }
}