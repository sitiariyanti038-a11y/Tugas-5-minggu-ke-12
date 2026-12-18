import 'dart:io';

void main() {
  print("================================");
  print("    PROGRAM MENYEDUH KOPI");
  print("           DI KOS");
  print("================================");

  print("\n1. Siapkan cangkir.");
  print("2. Siapkan sendok.");
  print("3. Siapkan kopi sachet.");
  print("4. Siapkan air.");

  stdout.write("\nApakah air panas tersedia? (ya/tidak): ");
  String jawaban = stdin.readLineSync() ?? "tidak";

  bool airPanasTersedia = jawaban.trim().toLowerCase() == "ya";

  if (airPanasTersedia) {
    print("\nAir panas sudah tersedia.");
  } else {
    print("\nAir panas tidak tersedia.");
    print("Masak air menggunakan teko listrik.");
    print("Tunggu hingga air mendidih.");
    print("Air panas sudah tersedia.");
  }

  print("\n5. Gunting bungkus kopi sachet.");
  print("6. Tuangkan kopi ke dalam cangkir.");
  print("7. Tuangkan air panas secukupnya.");

  print("\n================================");
  print("Kopi sudah siap diminum!");
  print("Selamat menikmati kopi di kos!");
  print("================================");
}
