class BrailleService {
  // Arapça -> Braille haritası (Bunu senin service dosyanın içinden alıp genişleteceğiz)
  static final Map<String, String> _arabicToBrailleMap = {
    'ا': '1', 'ب': '12', 'ت': '2345', 'ث': '1456', 
    'ج': '245', 'ح': '156', 'خ': '1346', 
    // ... Diğer harfler buraya eklenecek
  };

  // Metni Braille'e çevirir
  static String convertToBraille(String text) {
    String result = "";
    for (int i = 0; i < text.length; i++) {
      String char = text[i];
      result += _arabicToBrailleMap[char] ?? ""; // Eşleşme yoksa boş geç
    }
    return result;
  }

  // Bir Braille karakterinin 6 noktasından hangilerinin dolu olduğunu döner
  // Örnek: '1' (Elif) -> [true, false, false, false, false, false]
  static List<bool> getBrailleDots(String brailleChar) {
    // Braille mantığı: 1, 2, 3 (Sol sütun) - 4, 5, 6 (Sağ sütun)
    // Bu mapping senin kullandığın braille standardına göre ayarlanır
    List<bool> dots = List.filled(6, false);
    
    // Basit bir parser örneği (Senin service mantığına göre güncellenmeli)
    // Eğer logic "134" gibi string ise:
    if (brailleChar.contains('1')) dots[0] = true;
    if (brailleChar.contains('2')) dots[1] = true;
    if (brailleChar.contains('3')) dots[2] = true;
    if (brailleChar.contains('4')) dots[3] = true;
    if (brailleChar.contains('5')) dots[4] = true;
    if (brailleChar.contains('6')) dots[5] = true;
    
    return dots;
  }
}