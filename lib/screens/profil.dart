import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfilScreen extends StatefulWidget {
  const ProfilScreen({super.key});

  @override
  State<ProfilScreen> createState() => _ProfilScreenState();
}

class _ProfilScreenState extends State<ProfilScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var udbBiru = const Color(0xff003366);
    var udbBiruMuda = const Color(0xff0052a2);

    var header = Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [udbBiru, udbBiruMuda]
        )
      )
    );

    ImageProvider profileImage;
    if (_image != null) {
      profileImage = FileImage(_image!);
    } else {
      profileImage = const AssetImage('assets/images/profil.jpeg');
    }

    var avatar = GestureDetector(
      onTap: _pickImage,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            width: 130, height: 130,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 5),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 15, offset: const Offset(0, 5))],
              image: DecorationImage(
                image: profileImage,
                fit: BoxFit.cover,
                onError: (exception, stackTrace) {
                  // Fallback if local asset is missing
                }
              )
            ),
            child: null,
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: udbBiru, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
            child: const Icon(Icons.camera_alt, color: Colors.white, size: 18)
          )
        ]
      )
    );

    var profileData = Column(
      children: [
        const Text('Setyo Gagah Widiarno', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, letterSpacing: -0.5)),
        const SizedBox(height: 6),
        Text(
          'Mahasiswa Teknik Informatika',
          style: TextStyle(color: udbBiru, fontSize: 16, fontWeight: FontWeight.w700)
        ),
        const Text(
          'Universitas Duta Bangsa Surakarta',
          style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500)
        )
      ]
    );

    var infoSection = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        children: [
          _tile(Icons.mail_outline_rounded, 'Email', '240103119@udb.ac.id', udbBiru),
          const SizedBox(height: 16),
          _tile(Icons.phone_iphone_rounded, 'Telepon', '+62 821-4683-7575', udbBiru),
          const SizedBox(height: 16),
          _tile(Icons.location_on_rounded, 'Alamat', 'Jl. Bajarsari, Kec. Tawangmangu, Kabupaten Karanganyar, Jawa Tengah 57792', udbBiru),
          const SizedBox(height: 16),
          _tile(Icons.cake_rounded, 'Tanggal Lahir', '02 September 2005', udbBiru)
        ]
      )
    );

    var footerLogo = Opacity(
      opacity: 0.6,
      child: Image.network(
        'https://upload.wikimedia.org/wikipedia/id/1/10/Universitas_Duta_Bangsa_logo.jpeg?_=20240322200509',
        width: 100,
        errorBuilder: (context, error, stackTrace) => Column(
          children: [
            Icon(Icons.school, size: 60, color: udbBiru.withOpacity(0.2)),
            const Text('UDB Surakarta', style: TextStyle(fontSize: 10, color: Colors.grey))
          ]
        )
      )
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                header,
                Positioned(top: 110, child: avatar)
              ]
            ),
            const SizedBox(height: 75),
            profileData,
            const SizedBox(height: 40),
            infoSection,
            const SizedBox(height: 50),
            footerLogo,
            const SizedBox(height: 30)
          ]
        )
      )
    );
  }

  Widget _tile(IconData icon, String title, String text, Color accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xfff5f9ff),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: accent.withOpacity(0.05), width: 1)
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: accent.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4))]),
            child: Icon(icon, color: accent, size: 20)
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: accent.withOpacity(0.5), letterSpacing: 0.5)),
                const SizedBox(height: 2),
                Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87))
              ]
            )
          )
        ]
      )
    );
  }
}
