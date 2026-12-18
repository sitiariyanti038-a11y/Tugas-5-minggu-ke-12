import 'dart:io';

// FUNGSI 1: Menampilkan judul
void tampilkanJudul() {
  print("================================");
  print("    PROGRAM MENYEDUH KOPI");
  print("           DI KOS");
  print("================================");
}

// FUNGSI 2: Menyiapkan peralatan
void siapkanPeralatan() {
  print("\n1. Siapkan cangkir.");
  print("2. Siapkan sendok.");
  print("3. Siapkan kopi sachet.");
  print("4. Siapkan air.");
}

// FUNGSI 3: Membaca jawaban pengguna
String bacaJawabanAir() {
  stdout.write("\nApakah air panas tersedia? (ya/tidak): ");
  return stdin.readLineSync() ?? "tidak";
}

// FUNGSI 4: Memeriksa air panas
// Arrow function pertama
bool periksaAirPanas(String jawaban) => jawaban.trim().toLowerCase() == "ya";

// FUNGSI 5: Memasak air
void masakAir() {
  print("\nAir panas tidak tersedia.");
  print("Masak air menggunakan teko listrik.");
  print("Tunggu hingga air mendidih.");
  print("Air panas sudah tersedia.");
}

// FUNGSI 6: Menyiapkan kopi
void siapkanKopi() {
  print("\n5. Gunting bungkus kopi sachet.");
  print("6. Tuangkan kopi ke dalam cangkir.");
}

// FUNGSI 7: Menuangkan air panas
void tuangkanAir() {
  print("7. Tuangkan air panas secukupnya.");
}

// FUNGSI 8: Menentukan jumlah adukan
// Arrow function kedua
// Parameter bernama dengan nilai bawaan
int tentukanJumlahAdukan({int jumlah = 3}) => jumlah;

// FUNGSI 9: Mengaduk kopi secara rekursif
void adukKopi(int jumlah) {
  // BASE CASE: Menghentikan rekursi
  if (jumlah <= 0) {
    print("Kopi selesai diaduk.");
    return;
  }

  print("Mengaduk kopi, sisa putaran: $jumlah");

  // RECURSIVE CASE
  adukKopi(jumlah - 1);
}

// FUNGSI 10: Menampilkan hasil akhir
void tampilkanSelesai() {
  print("\n================================");
  print("Kopi sudah siap diminum!");
  print("Selamat menikmati kopi di kos!");
  print("================================");
}

// FUNGSI 11: Menjalankan proses penyeduhan
void jalankanPenyeduhan() {
  tampilkanJudul();
  siapkanPeralatan();

  String jawaban = bacaJawabanAir();
  bool airPanasTersedia = periksaAirPanas(jawaban);

  if (airPanasTersedia) {
    print("\nAir panas sudah tersedia.");
  } else {
    masakAir();
  }

  siapkanKopi();
  tuangkanAir();

  int jumlahAdukan = tentukanJumlahAdukan();

  print("\nProses mengaduk kopi:");
  adukKopi(jumlahAdukan);

  tampilkanSelesai();
}

// PROGRAM UTAMA
void main() {
  jalankanPenyeduhan();
}
