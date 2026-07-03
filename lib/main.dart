import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

void main() {
  runApp(const StyleFitApp());
}

class StyleFitApp extends StatelessWidget {
  const StyleFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StyleFit OOTD',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final ImagePicker _picker = ImagePicker();

  // --- DATA FOTO AWAL (Sudah diganti jadi kaos putih polos, bukan muka orang!) ---
  List<dynamic> listAtasan = [
    'https://images.unsplash.com/photo-1581655353564-df123a1eb820?w=500', 
  ];

  List<dynamic> listBawahan = [
    'https://images.unsplash.com/photo-1542272604-787c3835535d?w=500', 
  ];

  List<dynamic> listSepatu = [
    'https://images.unsplash.com/photo-1549298916-b41d501d3772?w=500', 
  ];

  dynamic atasanTerpilih;
  dynamic bawahanTerpilih;
  dynamic sepatuTerpilih;

  void acakOOTD() {
    if (listAtasan.isEmpty || listBawahan.isEmpty || listSepatu.isEmpty) return;
    setState(() {
      atasanTerpilih = (List.from(listAtasan)..shuffle()).first;
      bawahanTerpilih = (List.from(listBawahan)..shuffle()).first;
      sepatuTerpilih = (List.from(listSepatu)..shuffle()).first;
    });
  }

  Future<void> tambahBaju(String kategori) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    
    if (image != null) {
      setState(() {
        File fileBaru = File(image.path);
        if (kategori == 'Atasan') {
          listAtasan.add(fileBaru);
          atasanTerpilih = fileBaru;
        } else if (kategori == 'Bawahan') {
          listBawahan.add(fileBaru);
          bawahanTerpilih = fileBaru;
        } else if (kategori == 'Sepatu') {
          listSepatu.add(fileBaru);
          sepatuTerpilih = fileBaru;
        }
      });
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$kategori baru berhasil ditambahkan!')),
      );
    }
  }

  Widget tampilinGambar(dynamic sumber) {
    if (sumber == null) {
      return const Center(child: Text('Kosong'));
    }
    if (sumber is String) {
      return Image.network(sumber, fit: BoxFit.cover);
    } else {
      return Image.file(sumber, fit: BoxFit.cover);
    }
  }

  @override
  void initState() {
    super.initState();
    atasanTerpilih = listAtasan[0];
    bawahanTerpilih = listBawahan[0];
    sepatuTerpilih = listSepatu[0];
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // TAB GENERATOR
      Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const Text(
                'Rekomendasi OOTD Kamu Hari Ini:',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(10)),
                child: tampilinGambar(atasanTerpilih),
              ),
              const Icon(Icons.add, size: 20, color: Colors.grey),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(10)),
                child: tampilinGambar(bawahanTerpilih),
              ),
              const Icon(Icons.add, size: 20, color: Colors.grey),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(10)),
                child: tampilinGambar(sepatuTerpilih),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: acakOOTD,
                icon: const Icon(Icons.casino),
                label: const Text('Acak OOTD Baru!'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      // TAB LEMARI SAYA
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.checkroom, size: 80, color: Colors.deepPurple),
            const SizedBox(height: 10),
            const Text('Lemari Baju Kamu', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => tambahBaju('Atasan'),
              icon: const Icon(Icons.add_photo_alternate),
              label: const Text('Tambah Atasan (Baju/Kemeja)'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(280, 45)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => tambahBaju('Bawahan'),
              icon: const Icon(Icons.add_photo_alternate),
              label: const Text('Tambah Bawahan (Celana/Rok)'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(280, 45)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => tambahBaju('Sepatu'),
              icon: const Icon(Icons.add_photo_alternate),
              label: const Text('Tambah Sepatu'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(280, 45)),
            ),
          ],
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('👕 StyleFit - OOTD Randomizer'),
        backgroundColor: Colors.deepPurple[50],
        centerTitle: true,
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.shuffle), label: 'Generator'),
          BottomNavigationBarItem(icon: Icon(Icons.inventory), label: 'Lemari Saya'),
        ],
      ),
    );
  }
}