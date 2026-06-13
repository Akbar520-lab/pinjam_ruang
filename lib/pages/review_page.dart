// lib/pages/review_page.dart
import 'package:flutter/material.dart';

class ReviewPage extends StatelessWidget {
  final String roomName;
  final String selectedDay;
  final String selectedDate;
  final String selectedTime;

  const ReviewPage({
    super.key,
    required this.roomName,
    required this.selectedDay,
    required this.selectedDate,
    required this.selectedTime,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F1F0), // Latar belakang abu-hijau terang sesuai tema
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. HEADER (Tombol Back, Search, Favorite)
              _buildHeader(context),

              const SizedBox(height: 24),

              // 2. JUDUL UTAMA
              const Text(
                'Review & Konfirmasi',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              
              const SizedBox(height: 28),

              // 3. SEKSI DETAIL RINGKASAN JADWAL
              _buildReviewSummary(),

              const SizedBox(height: 16),

              // INDIKATOR TITIK-TITIK SLIDER (Carousel Dots)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: index == 0 ? 10 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: index == 0 ? Colors.black45 : Colors.black12,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              ),

              const SizedBox(height: 32),

              // 4. SEKSI DETAIL PEMBOOKING
              const Text(
                'Detail Pembooking',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(height: 12),
              _buildPembookingForm(),

              const SizedBox(height: 24),

              // 5. SEKSI TAMBAHAN (ACARA KEGIATAN)
              const Text(
                'Tambahan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 3, 3, 3)),
              ),
              const SizedBox(height: 12),
              _buildTambahanForm(),

              const SizedBox(height: 40),

              // 6. TOMBOL SUBMIT (Lanjutkan Ke Pembayaran)
              _buildSubmitButton(context),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET SUB-KOMPONEN ---

  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black, size: 26),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.favorite_border, color: Colors.black, size: 26),
              onPressed: () {},
            ),
          ],
        )
      ],
    );
  }

  Widget _buildReviewSummary() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(1.1),
          1: FlexColumnWidth(1.9),
        },
        children: [
          TableRow(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 6.0),
                child: Text('Ruangan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: Text(
                  roomName,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          TableRow(
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 6.0),
                child: Text('Tanggal & Waktu', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6.0),
                child: Text(
                  '$selectedDay, $selectedDate JUni,\n$selectedTime - 12.00', // Sesuai typo teks "JUni" pada gambar desain kamu
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, height: 1.3),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPembookingForm() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black54),
      ),
      child: const Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Nama',
              hintStyle: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w500),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black54)),
              focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.black)),
            ),
          ),
          TextField(
            decoration: InputDecoration(
              hintText: 'Telephone',
              hintStyle: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.w500),
              contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: InputBorder.none,
            ),
            keyboardType: TextInputType.phone,
          ),
        ],
      ),
    );
  }

  Widget _buildTambahanForm() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black54),
      ),
      child: const TextField(
        maxLines: null,
        decoration: InputDecoration(
          hintText: 'Acara Kegiatan',
          hintStyle: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.w500),
          contentPadding: EdgeInsets.all(16),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF247A75),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 0,
        ),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Menuju ke Halaman booking...')),
          );
        },
        child: const Text(
          'Booking',
          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}