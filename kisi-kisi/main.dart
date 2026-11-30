// ============================================================
// UAS OOP - Supermarket Apa Adanya
// File: main.dart
//
// Konsep materi yang dipakai di file ini:
// 1. Abstract class   -> Produk (tidak bisa dibuat objek langsung)
// 2. Inheritance      -> Produksususteril & Produksusuuht "extends" Produk
// 3. Mixin            -> Produksususteril "with" Diskon
// 4. Constructor      -> named parameters {id:, nama:, harga:, ...}
// 5. Getter & Setter  -> getnama, getharga, sethargadiskon, dst.
// 6. Polymorphism     -> List<Produk> menyimpan 2 jenis produk berbeda
// ============================================================

import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// List bertipe induk (Produk) bisa diisi objek anak = polymorphism
List<Produk> katalog = [];

// Penghitung ID otomatis
int nomor = 1;

void main() {
  while (true) {
    tampilmenu();
    stdout.write('Pilih Menu (1/2/3): ');
    String? pilihan = stdin.readLineSync();

    switch (pilihan) {
      case '1':
        tambahproduk();
        break;
      case '2':
        lihatproduk();
        break;
      case '3':
        hapusproduk();
        break;
      default:
        print('Pilihan tidak valid');
    }
  }
}

void tampilmenu() {
  print('\n--Supermarket Apa Adanya--');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
}

void tambahproduk() {
  print('\n-- Tambah Produk --');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih Produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // ----- Susu Steril -----
    stdout.write('Nama Produk Susu Steril : ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk Susu Steril : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
    String? pilihKemasan = stdin.readLineSync();
    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    }

    stdout.write('Apakah ada Diskon (ya/tidak) : ');
    String? adaDiskon = stdin.readLineSync();
    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Berapa persen diskon ? (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    Produksususteril susu = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // hargaDiskon() dari mixin Diskon, hasilnya disimpan lewat setter
    if (persen > 0) {
      susu.sethargadiskon = susu.hargaDiskon(persen, harga);
    }

    katalog.add(susu);
  } else if (jenis == '2') {
    // ----- Susu UHT -----
    stdout.write('Nama Produk Susu UHT : ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk Susu UHT : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Rasa Produk Susu UHT: ');
    String rasa = stdin.readLineSync() ?? '';

    Produksusuuht uht = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(uht);
  } else {
    print('Pilihan tidak valid');
    return;
  }

  nomor++;
  print('Produk berhasil ditambahkan');
}

void lihatproduk() {
  print('\n-- Lihat Produk --');

  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  for (int i = 0; i < katalog.length; i++) {
    var element = katalog[i];
    int no = i + 1;

    // Operator "is" mengecek tipe asli objek di dalam List<Produk>
    if (element is Produksususteril) {
      var diskon = element.gethargadiskon > 0
          ? element.gethargadiskon
          : 'Tidak ada Diskon';
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getkemasan} | $diskon');
    } else if (element is Produksusuuht) {
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getrasa}');
    }
  }
}

void hapusproduk() {
  // Tampilkan daftar dulu supaya user bisa melihat ID
  lihatproduk();

  // Hapus hanya berjalan jika katalog tidak kosong
  if (katalog.isEmpty) return;

  stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
  int? id = int.tryParse(stdin.readLineSync() ?? '');

  // Cari berdasarkan getid
  int index = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == id) {
      index = i;
      break;
    }
  }

  if (index == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  stdout.write('Apakah Anda yakin hapus produk ${katalog[index].getnama}? (ya/tidak): ');
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi == 'ya') {
    katalog.removeAt(index);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}