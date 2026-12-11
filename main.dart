import 'dart:io';

abstract class Layanan {
  int _id;
  String _namaPelanggan;
  double _hargaPerKg;
  Layanan({required int id, required String namaPelanggan, required double hargaPerKg})
      : _id = id, _namaPelanggan = namaPelanggan, _hargaPerKg = hargaPerKg;

  int get getid => _id;
  String get getpelanggan => _namaPelanggan;
  double get getharga => _hargaPerKg;
}

mixin DiskonMember {
  double _hargaMember = 0;
  double hitungDiskonMember(int persen, double harga) => harga - (harga * persen / 100);
  double get gethargamember => _hargaMember;
  set sethargamember(double val) => _hargaMember = val;
}

class CuciExpress extends Layanan with DiskonMember {
  String _pewangi;
  CuciExpress({required super.id, required super.namaPelanggan, required super.hargaPerKg, required String pewangi})
      : _pewangi = pewangi;
  String get getpewangi => _pewangi;
}

class CuciReguler extends Layanan {
  String _estimasiHari;
  CuciReguler({required super.id, required super.namaPelanggan, required super.hargaPerKg, required String estimasiHari})
      : _estimasiHari = estimasiHari;
  String get getestimasi => _estimasiHari;
}

List<Layanan> antreanLaundry = [];
int nomor = 1;

void main() {
  while (true) {
    tampilmenu();
    stdout.write("Pilih menu (1/2/3): ");
    switch (stdin.readLineSync()) {
      case '1': tambahlayanan(); break;
      case '2': lihatlayanan(); break;
      case '3': hapuslayanan(); break;
      default: print("Pilihan tidak valid!");
    }
    print("");
  }
}

void tampilmenu() {
  print("--Laundry Bersih Kilat--");
  print("(1) Tambah Pesanan");
  print("(2) Lihat Pesanan");
  print("(3) Hapus Pesanan");
}

void tambahlayanan() {
  print("\n(1) Cuci Express | (2) Cuci Reguler");
  stdout.write("Pilih jenis: ");
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    stdout.write("Nama Pelanggan: ");
    String nama = stdin.readLineSync() ?? "";
    stdout.write("Total Harga: ");
    double harga = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Pewangi (1. Lavender / 2. Sakura): ");
    String? p = stdin.readLineSync();
    String pewangi = (p == '1') ? 'Lavender' : (p == '2' ? 'Sakura' : '');

    stdout.write("Apakah pelanggan member? (ya/tidak): ");
    String? isMember = stdin.readLineSync()?.toLowerCase();
    int persen = 0;
    if (isMember == 'ya') {
      stdout.write("Diskon member (tanpa %): ");
      persen = int.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    }

    var pesanan = CuciExpress(id: nomor, namaPelanggan: nama, hargaPerKg: harga, pewangi: pewangi);
    if (persen > 0) {
      pesanan.sethargamember = pesanan.hitungDiskonMember(persen, harga);
    }
    antreanLaundry.add(pesanan);
    nomor++;
    print("Pesanan berhasil ditambahkan");
  } else if (jenis == '2') {
    stdout.write("Nama Pelanggan: ");
    String nama = stdin.readLineSync() ?? "";
    stdout.write("Total Harga: ");
    double harga = double.tryParse(stdin.readLineSync() ?? "0") ?? 0;
    stdout.write("Estimasi Selesai (contoh: 3 Hari): ");
    String estimasi = stdin.readLineSync() ?? "";

    antreanLaundry.add(CuciReguler(id: nomor, namaPelanggan: nama, hargaPerKg: harga, estimasiHari: estimasi));
    nomor++;
    print("Pesanan berhasil ditambahkan");
  }
}

void lihatlayanan() {
  if (antreanLaundry.isEmpty) {
    print("Antrean laundry masih kosong");
    return;
  }
  for (int i = 0; i < antreanLaundry.length; i++) {
    var el = antreanLaundry[i];
    if (el is CuciExpress) {
      String infoMember = el.gethargamember > 0 ? "${el.gethargamember}" : "Bukan Member";
      print("${i + 1}. id : ${el.getid} | ${el.getpelanggan} | ${el.getharga} | ${el.getpewangi} | $infoMember");
    } else if (el is CuciReguler) {
      print("${i + 1}. id : ${el.getid} | ${el.getpelanggan} | ${el.getharga} | ${el.getestimasi}");
    }
  }
}

void hapuslayanan() {
  lihatlayanan();
  if (antreanLaundry.isEmpty) return;

  stdout.write("Masukkan ID pesanan yang ingin dihapus: ");
  int? idCari = int.tryParse(stdin.readLineSync() ?? "");
  int idx = antreanLaundry.indexWhere((el) => el.getid == idCari);

  if (idx == -1) {
    print("Pesanan tidak ada dalam list");
  } else {
    stdout.write("Apakah Anda yakin hapus pesanan ${antreanLaundry[idx].getpelanggan}? (ya/tidak): ");
    if (stdin.readLineSync()?.toLowerCase() == 'ya') {
      antreanLaundry.removeAt(idx);
      print("Pesanan berhasil dihapus");
    } else {
      print("Pesanan tidak jadi dihapus");
    }
  }
}
