import 'package:flutter/material.dart';
// Import semua screen agar terdeteksi oleh compiler
import 'package:barber_ui/screens/wallet_screen.dart';
import 'package:barber_ui/screens/tarik_saldo_screen.dart';
import 'package:barber_ui/screens/riwayat_screen.dart';
import 'package:barber_ui/screens/profil_screen.dart';
import 'package:barber_ui/screens/edit_profil_screen.dart';
import 'package:barber_ui/screens/password_screen.dart';
import 'package:barber_ui/screens/system_fee_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Barber Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        // Kita perbaiki AppBar agar backgroundnya PUTIH dan teks HITAM sesuai gambar
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: Colors.black),
        ),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB800), // Warna kuning tombol utama
        ),
      ),
      // Halaman awal tetap WalletScreen
      home: const WalletScreen(),
      
      // Daftarkan rute di sini agar bisa pindah halaman dengan Navigator.pushNamed
      routes: {
        '/wallet': (context) => const WalletScreen(),
        '/tarik-saldo': (context) => const TarikSaldoScreen(),
        '/riwayat': (context) => const RiwayatScreen(),
        '/profil': (context) => const ProfilScreen(),
        '/edit-profil': (context) => const EditProfilScreen(),
        '/ubah-password': (context) => const PasswordScreen(),
        '/system-fee': (context) => const SystemFeeScreen(),
      },
    );
  }
}