import 'package:flutter/material.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: const Text(
              "Tips Menjaga Lingkungan",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2E7D32),
              ),
            ),
          ),
          const SizedBox(height: 12),

          ExpansionTile(
            leading: const Icon(Icons.help_outline, color: Colors.green),
            title: const Text('Apa itu sampah?'),
            children: const [
              Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  'Sampah adalah sisa kegiatan manusia atau proses alam yang tidak lagi memiliki nilai ekonomis. Sampah yang tidak diolah dapat mencemari lingkungan.',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.loop, color: Colors.green),
            title: const Text('Reduce, Reuse, Recycle (3R)'),
            children: const [
              Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  '3R: Kurangi penggunaan barang sekali pakai (Reduce), gunakan ulang jika memungkinkan (Reuse), dan daur ulang bahan yang bisa diolah kembali (Recycle).',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.grass, color: Colors.green),
            title: const Text('Komposting (Sampah Organik)'),
            children: const [
              Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  'Komposting adalah proses mengubah sampah organik (sisa sayur, buah, daun) menjadi pupuk alami. Bisa dilakukan di rumah dengan wadah kompos sederhana.',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),

          ExpansionTile(
            leading: const Icon(Icons.delete_outline, color: Colors.green),
            title: const Text('Pemilahan Sampah'),
            children: const [
              Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  'Pisahkan sampah organik, anorganik, dan bahan berbahaya. Pemilahan memudahkan proses daur ulang dan mengurangi volume sampah ke TPA.',
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Langkah praktis', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('• Bawa tas kain saat belanja.'),
                  Text('• Pisahkan sampah di rumah.'),
                  Text('• Mulai kompos dari sisa dapur.'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

