import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const background = Color(0xFFF6FBF6);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          children: [
            const SizedBox(height: 8),
            Center(
              child: Column(
                children: const [
                  Text(
                    'Tips Menjaga Lingkungan',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Praktis • Mudah • Ramah Lingkungan',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    imageAsset: 'images/tanaman.jpg',
                    title: 'Tanam Pohon',
                    desc: 'Mulai dari pot sederhana di rumah.',
                    onTapMessage: 'Coba tanam satu pohon atau tanaman tahunan di pekarangan.',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    imageAsset: 'images/gunakan_kembali.png',
                    title: 'Gunakan Lagi',
                    desc: 'Bawa botol & tas yang bisa dipakai ulang.',
                    onTapMessage: 'Botol minum stainless membantu kurangi plastik sekali pakai.',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _buildInfoCard(
                    imageAsset: 'images/kompos_dapur.jpg',
                    title: 'Kompos',
                    desc: 'Ubah sisa dapur jadi pupuk.',
                    onTapMessage: 'Kamu bisa mulai kompos dengan ember berlubang.',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildInfoCard(
                    imageAsset: 'images/jaga_kebersihan.png',
                    title: 'Jaga Kebersihan',
                    desc: 'Aksi kecil, dampak besar.',
                    onTapMessage: 'Mulai dari membersihkan sampah di jalan dekat rumah.',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'images/tips/handmade.png',
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (c, o, s) => Container(
                        width: 64,
                        height: 64,
                        color: const Color(0xFFE8F5E9),
                        child: const Icon(Icons.nature_people, color: Colors.green, size: 36),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Mulai dari diri sendiri — hal kecil seperti membawa tas kain dan memilah sampah membuat perbedaan.',
                      style: TextStyle(fontSize: 14, height: 1.4),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 14),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Terima kasih sudah peduli — ayo lakukan langkah kecil hari ini!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 18.0, vertical: 12.0),
                  child: Text(
                    'Ayo Lakukan',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  static Widget _buildInfoCard({
    String? imageAsset,
    IconData? icon,
    required String title,
    required String desc,
    String? onTapMessage,
  }) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 4))],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (imageAsset != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  imageAsset,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (c, o, s) => Icon(icon ?? Icons.help_outline, color: Colors.green, size: 40),
                ),
              )
            else
              Icon(icon ?? Icons.lightbulb, color: Colors.green, size: 40),

            const SizedBox(height: 10),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF2E7D32)),
            ),
            const SizedBox(height: 6),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: Color.fromARGB(221, 0, 0, 0)),
            ),
          ],
        ),
      ),
    );
  }
}
