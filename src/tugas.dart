import 'dart:io';

void main() {
  // Input nama karyawan
  stdout.write("Masukkan nama karyawan: ");
  String? nama = stdin.readLineSync();

  // Input jumlah jam kerja
  stdout.write("Masukkan jumlah jam kerja dalam seminggu: ");
  int jamKerja = int.parse(stdin.readLineSync()!);

  // Input upah per jam
  stdout.write("Masukkan upah per jam: ");
  double upahPerJam = double.parse(stdin.readLineSync()!);

  // Input status karyawan
  stdout.write("Apakah karyawan tetap? (true/false): ");
  bool statusTetap = stdin.readLineSync()!.toLowerCase() == "true";

  // Hitung gaji kotor
  double gajiKotor = jamKerja * upahPerJam;

  // Hitung pajak
  double pajak = statusTetap ? gajiKotor * 0.10 : gajiKotor * 0.05;

  // Hitung gaji bersih
  double gajiBersih = gajiKotor - pajak;

  // Tampilkan hasil
  print("\n=== Data Gaji Karyawan ===");
  print("Nama Karyawan : $nama");
  print("Jam Kerja     : $jamKerja jam");
  print("Upah per Jam  : Rp ${upahPerJam.toStringAsFixed(0)}");
  print("Status        : ${statusTetap ? "Tetap" : "Kontrak"}");
  print("-----------------------------");
  print("Gaji Kotor    : Rp ${gajiKotor.toStringAsFixed(0)}");
  print("Pajak         : Rp ${pajak.toStringAsFixed(0)}");
  print("Gaji Bersih   : Rp ${gajiBersih.toStringAsFixed(0)}");
}
