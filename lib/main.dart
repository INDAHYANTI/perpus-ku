import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const purple = Color(0xFF6A3DB8);
const light = Color(0xFFEDE7F6);
class Assets {
  static const logo = 'assets/images/logo.png'; // ikon buku putih (transparan)
  static const splash = 'assets/images/splash_bg.jpg'; // foto rak buku
  static const banner = 'assets/images/banner.jpg'; // banner beranda
  static const python = 'assets/images/books/python.jpg';
  static const chemistry = 'assets/images/books/chemistry.jpg';
  static const sociology = 'assets/images/books/sociology.jpg';
  static const thanks = 'assets/images/terima_kasih.png'; // ilustrasi amplop halaman Terima kasih
  static const avatar = 'assets/images/avatar.png'; // foto profil default
  static const bodoamat = 'assets/images/books/bodoamat.jpg';
  static const dasar = 'assets/images/books/dasar.jpg';
}

Widget avatarImg(double r) => CircleAvatar(
    radius: r,
    backgroundColor: light,
    child: ClipOval(child: asset(Assets.avatar, w: r * 2, h: r * 2, fallback: Icon(Icons.person, size: r * 1.2, color: purple))));

Widget asset(String path, {double? w, double? h, BoxFit fit = BoxFit.cover, Widget? fallback}) =>
    Image.asset(path, width: w, height: h, fit: fit, errorBuilder: (_, __, ___) => fallback ?? SizedBox(width: w, height: h));

final softShadow = [BoxShadow(color: purple.withOpacity(.12), blurRadius: 14, offset: const Offset(0, 5))];

class WaveClipper extends CustomClipper<Path> {
  final bool flip;
  const WaveClipper({this.flip = false});
  @override
  Path getClip(Size s) {
    final p = Path();
    if (!flip) {
      p.lineTo(0, s.height - 30);
      p.quadraticBezierTo(s.width * .25, s.height, s.width * .5, s.height - 22);
      p.quadraticBezierTo(s.width * .8, s.height - 50, s.width, s.height - 18);
      p.lineTo(s.width, 0);
    } else {
      p.moveTo(0, 30);
      p.quadraticBezierTo(s.width * .3, -10, s.width * .55, 22);
      p.quadraticBezierTo(s.width * .85, 50, s.width, 10);
      p.lineTo(s.width, s.height);
      p.lineTo(0, s.height);
    }
    p.close();
    return p;
  }

  @override
  bool shouldReclip(CustomClipper<Path> o) => false;
}

class BottomWave extends StatelessWidget {
  const BottomWave({super.key});
  @override
  Widget build(BuildContext context) => ClipPath(
      clipper: const WaveClipper(flip: true),
      child: Container(height: 70, decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF7E57C9), Color(0xFF4A2490)]))));
}

Widget empty(String t) => Center(
    child: Column(mainAxisSize: MainAxisSize.min, children: [
  Icon(Icons.auto_stories_outlined, size: 64, color: purple.withOpacity(.35)),
  const SizedBox(height: 10),
  Text(t, style: const TextStyle(color: Colors.black45, fontSize: 12)),
]));

int cnt(String st) => Store.loans.where((l) => l.member == Store.name && l.status == st).length;

Widget stat(String t, int n, IconData i) => Expanded(
    child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow),
        child: Column(children: [Icon(i, color: purple, size: 20), const SizedBox(height: 4), Text('$n', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), Text(t, style: const TextStyle(fontSize: 10, color: Colors.black54))])));

Widget infoChip(IconData i, String t) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(color: light, borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(i, size: 14, color: purple), const SizedBox(width: 6), Text(t, style: const TextStyle(fontSize: 11))]));

// ===================== DATA =====================
class Book {
  String title, author, cat, desc;
  int stock;
  Color color;
  String? img;
  Book(this.title, this.author, this.cat, this.stock, this.color,
      {this.img,
      this.desc =
          'Buku ini membahas salah satu bahasa pemrograman yaitu Python yang lebih luas, mudah dipahami, dan cocok untuk siapa saja yang ingin mengetahui lebih jauh tentang pemrograman atau informatika.'});
}

class Loan {
  Book book;
  DateTime start, due;
  String status; // Dipinjam, Selesai, Denda
  String member;
  Loan(this.book, this.start, this.due, this.status, this.member);
}

class Store {
  static bool isStaff = false;
  static String name = 'Siti Syariah';
  static String id = '00234312';
  static bool notif = true;
  static Map<String, String>? current;
  static List<Map<String, String>> accounts = [
    {'email': 'siti@gmail.com', 'pass': '123456', 'name': 'Siti Syariah', 'id': '00234312', 'role': 'mahasiswa'},
    {'email': 'petugas@gmail.com', 'pass': '123456', 'name': 'Petugas', 'id': '001657', 'role': 'pegawai'},
  ];
  static List<Book> books = [
    Book('Pemrograman Python', 'Informatika', 'Informatika', 100, Colors.blue.shade800, img: Assets.python),
    Book('Physical Chemistry', 'Kimia', 'Sains', 90, Colors.black87, img: Assets.chemistry),
    Book('Basics Of Sociology', 'Sosial', 'Sosial', 55, Colors.brown.shade300, img: Assets.sociology),
    Book('Sebuah Seni Untuk Bersikap Bodo Amat', 'Mark Manson', 'Sosial', 50, Colors.orange.shade800, img: Assets.bodoamat),
    Book('Dasar Dasar Pemrograman', 'Informatika', 'Informatika', 40, Colors.grey.shade600, img: Assets.dasar),
  ];
  static List<Map<String, String>> members = [
    {'n': 'Siti Syariah', 'nim': '00234312'},
    {'n': 'Siti Fatima', 'nim': '00234313'},
    {'n': 'Indah Yanti', 'nim': '00234315'},
    {'n': 'Rahmawina', 'nim': '00234314'},
    {'n': 'Salsaa', 'nim': '00234316'},
    {'n': 'Nayra', 'nim': '00234312'},
  ];
  static List<Loan> seedLoans(String m) => [
        Loan(books[0], DateTime(2026, 11, 3), DateTime(2026, 11, 10), 'Selesai', m),
        Loan(books[1], DateTime(2026, 11, 8), DateTime(2026, 11, 15), 'Selesai', m),
        Loan(books[2], DateTime(2026, 11, 10), DateTime(2026, 11, 17), 'Denda', m),
        Loan(books[3], DateTime(2026, 11, 25), DateTime(2026, 12, 2), 'Dipinjam', m),
        Loan(books[4], DateTime(2026, 11, 28), DateTime(2026, 12, 5), 'Dipinjam', m),
      ];
  static late List<Loan> loans = seedLoans('Siti Syariah');
}

String fmt(DateTime d) {
  const m = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
  return '${d.day} ${m[d.month - 1]} ${d.year}';
}

// ===================== HELPERS =====================
void go(BuildContext c, Widget w) => Navigator.push(
    c,
    PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, a, __) => w,
        transitionsBuilder: (_, a, __, child) => FadeTransition(
            opacity: a,
            child: SlideTransition(position: Tween(begin: const Offset(.08, 0), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOut)), child: child))));
void goReplace(BuildContext c, Widget w) =>
    Navigator.pushAndRemoveUntil(c, MaterialPageRoute(builder: (_) => w), (r) => false);
void snack(BuildContext c, String t) =>
    ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(t), duration: const Duration(seconds: 2)));

Widget pBtn(String t, VoidCallback f, {Widget? icon}) => Container(
    width: double.infinity,
    height: 50,
    decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFF5B2FA8), Color(0xFF8A5FD6)]),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: purple.withOpacity(.35), blurRadius: 14, offset: const Offset(0, 6))]),
    child: Material(
        color: Colors.transparent,
        child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: f,
            child: Center(
                child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (icon != null) ...[IconTheme(data: const IconThemeData(color: Colors.white), child: icon), const SizedBox(width: 6)],
              Text(t, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14))
            ])))));

InputDecoration deco(String h, IconData i) => InputDecoration(
    hintText: h,
    hintStyle: const TextStyle(fontSize: 13, color: Colors.black45),
    prefixIcon: Icon(i, color: Colors.black45, size: 20),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(vertical: 16),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE4DAF3))),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: purple, width: 1.5)));

PreferredSizeWidget bar(String t, {List<Widget>? actions}) => AppBar(
    backgroundColor: Colors.transparent,
    scrolledUnderElevation: 0,
    elevation: 0,
    centerTitle: true,
    foregroundColor: Colors.black,
    title: Text(t, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
    actions: actions);

Widget cover(Book b, {double w = 50, double h = 64}) {
  final r = BorderRadius.circular(w > 100 ? 10 : 5);
  final fallback = Container(
      width: w,
      height: h,
      decoration: BoxDecoration(gradient: LinearGradient(colors: [b.color, Color.lerp(b.color, Colors.black, .35)!], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: r),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.menu_book_rounded, color: Colors.white70, size: w * .4),
        if (w > 100) Padding(padding: const EdgeInsets.all(8), child: Text(b.title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
      ]));
  return Container(
      width: w,
      height: h,
      decoration: BoxDecoration(borderRadius: r, boxShadow: [BoxShadow(color: b.color.withOpacity(.35), blurRadius: 8, offset: const Offset(2, 4))]),
      child: ClipRRect(borderRadius: r, child: b.img == null ? fallback : asset(b.img!, w: w, h: h, fallback: fallback)));
}

Widget chip(String t, bool sel, VoidCallback f) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: GestureDetector(
        onTap: f,
        child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
            decoration: BoxDecoration(
                color: sel ? purple : Colors.white,
                border: Border.all(color: sel ? purple : const Color(0xFFD5C6EE)),
                boxShadow: sel ? softShadow : null,
                borderRadius: BorderRadius.circular(20)),
            child: Text(t, style: TextStyle(fontSize: 11, color: sel ? Colors.white : Colors.black)))));

Widget header(Widget child) => ClipPath(
    clipper: const WaveClipper(),
    child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 50, 20, 50),
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF4A2490), Color(0xFF7E57C9), Color(0xFF9A78E0)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
        child: Stack(alignment: Alignment.topCenter, children: [
          Positioned(right: -30, top: -30, child: CircleAvatar(radius: 60, backgroundColor: Colors.white.withOpacity(.07))),
          Positioned(left: -20, bottom: -20, child: CircleAvatar(radius: 40, backgroundColor: Colors.white.withOpacity(.06))),
          child,
        ])));

Widget logo({double s = 60}) => Column(mainAxisSize: MainAxisSize.min, children: [
      asset(Assets.logo, h: s, fit: BoxFit.contain, fallback: Icon(Icons.menu_book_rounded, color: Colors.white, size: s)),
      const SizedBox(height: 4),
      const Text('PerpusKu', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
      const Text('Membaca•Belajar•Berkembang', style: TextStyle(color: Colors.white70, fontSize: 9)),
    ]);

// ===================== MAIN =====================
void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PerpusKu',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: purple),
          scaffoldBackgroundColor: const Color(0xFFF8F5FD),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, elevation: 0, scrolledUnderElevation: 0, centerTitle: true),
          snackBarTheme: SnackBarThemeData(behavior: SnackBarBehavior.floating, backgroundColor: const Color(0xFF4A2490), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          textTheme: GoogleFonts.poppinsTextTheme()),
      builder: (context, child) => ColoredBox(
          color: const Color(0xFFE9E2F5),
          child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480), child: ClipRect(child: child!)))),
      home: const Splash());
}

// ===================== SPLASH & WELCOME =====================
class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (mounted) goReplace(context, const Welcome());
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        Container(decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFF3E1D80), Color(0xFF7E57C9)], begin: Alignment.topCenter, end: Alignment.bottomCenter))),
        asset(Assets.splash),
        Container(color: const Color(0xFF4A2490).withOpacity(.68)),
        Center(
            child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeOutBack,
                builder: (_, v, c) => Opacity(opacity: v.clamp(0.0, 1.0), child: Transform.scale(scale: .6 + .4 * v, child: c)),
                child: logo(s: 90))),
        const Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(child: SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white70)))),
      ]));
}

class Welcome extends StatelessWidget {
  const Welcome({super.key});
  Widget opt(BuildContext c, String t, String sub, IconData i, bool staff) => GestureDetector(
      onTap: () {
        Store.isStaff = staff;
        go(c, const Login());
      },
      child: Container(
          margin: const EdgeInsets.only(bottom: 20),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
          child: Row(children: [
            Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: light, borderRadius: BorderRadius.circular(12)), child: Icon(i, color: purple, size: 28)),
            const SizedBox(width: 16),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)), Text(sub, style: const TextStyle(fontSize: 11, color: Colors.black54))])),
            const Icon(Icons.arrow_forward_ios, size: 14, color: purple)
          ])));

  @override
  Widget build(BuildContext context) => Scaffold(
      bottomNavigationBar: const BottomWave(),
      body: Column(children: [
        header(const SizedBox(height: 20)),
        Expanded(
            child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(children: [
                  const Text('Selamat Datang', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const Text('Pilih Jenis Akun Untuk Melanjutkan', style: TextStyle(fontSize: 11, color: Colors.black54)),
                  const SizedBox(height: 40),
                  opt(context, 'Mahasiswa', 'Pinjam & baca buku', Icons.school, false),
                  opt(context, 'Pegawai', 'Kelola perpustakaan', Icons.work, true),
                ])))
      ]));
}

// ===================== LOGIN & OTP =====================
class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final e = TextEditingController(), p = TextEditingController();
  bool hide = true;

  void submit() {
    final em = e.text.trim().toLowerCase();
    if (em.isEmpty || p.text.isEmpty) return snack(context, 'Email/Nomor Telepon dan Password wajib diisi');
    final role = Store.isStaff ? 'pegawai' : 'mahasiswa';
    final found = Store.accounts.where((a) => a['email'] == em && a['role'] == role).toList();
    if (found.isEmpty) return snack(context, 'Akun belum terdaftar. Silakan daftar terlebih dahulu');
    if (found.first['pass'] != p.text) return snack(context, 'Password salah');
    Store.current = found.first;
    Store.name = found.first['name']!;
    Store.id = found.first['id']!;
    goReplace(context, const Shell());
  }

  Future<void> toRegister() async {
    final r = await Navigator.push<String>(context, MaterialPageRoute(builder: (_) => const Register()));
    if (r != null) {
      setState(() {
        e.text = r;
        p.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      bottomNavigationBar: const BottomWave(),
      body: SingleChildScrollView(
          child: Column(children: [
        header(Column(children: [logo(), if (Store.isStaff) const Text('Petugas', style: TextStyle(color: Colors.white, fontSize: 11))])),
        Padding(
            padding: const EdgeInsets.fromLTRB(28, 4, 28, 20),
            child: Column(children: [
              const Text('Login', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const Text('Masuk Ke Akun Anda', style: TextStyle(fontSize: 11, color: Colors.black54)),
              const SizedBox(height: 22),
              TextField(controller: e, keyboardType: TextInputType.emailAddress, decoration: deco('Email/Nomor Telepon', Icons.mail_outline)),
              const SizedBox(height: 14),
              TextField(
                  controller: p,
                  obscureText: hide,
                  onSubmitted: (_) => submit(),
                  decoration: deco('Password', Icons.lock_outline).copyWith(suffixIcon: IconButton(icon: Icon(hide ? Icons.visibility_off : Icons.visibility, size: 20), onPressed: () => setState(() => hide = !hide)))),
              const SizedBox(height: 24),
              pBtn('Masuk', submit),
              const SizedBox(height: 16),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('Belum punya akun? ', style: TextStyle(fontSize: 12)),
                GestureDetector(onTap: toRegister, child: const Text('Daftar', style: TextStyle(fontSize: 12, color: purple, fontWeight: FontWeight.bold))),
              ]),
            ]))
      ])));
}

class Register extends StatefulWidget {
  const Register({super.key});
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final n = TextEditingController(), i = TextEditingController(), e = TextEditingController(), p = TextEditingController(), c = TextEditingController();
  bool hide = true;

  void submit() {
    final em = e.text.trim().toLowerCase();
    final role = Store.isStaff ? 'pegawai' : 'mahasiswa';
    if ([n, i, e, p, c].any((x) => x.text.trim().isEmpty)) return snack(context, 'Semua kolom wajib diisi');
    if (!(em.contains('@') && em.contains('.')) && !RegExp(r'^\d{8,15}$').hasMatch(em)) return snack(context, 'Masukkan email atau nomor telepon yang valid');
    if (p.text.length < 6) return snack(context, 'Password minimal 6 karakter');
    if (p.text != c.text) return snack(context, 'Konfirmasi password tidak sama');
    if (Store.accounts.any((a) => a['email'] == em && a['role'] == role)) return snack(context, 'Akun sudah terdaftar, silakan login');
    Store.accounts.add({'email': em, 'pass': p.text, 'name': n.text.trim(), 'id': i.text.trim(), 'role': role});
    if (!Store.isStaff) {
      Store.members.add({'n': n.text.trim(), 'nim': i.text.trim()});
      Store.loans.addAll(Store.seedLoans(n.text.trim())); // data contoh 5 peminjaman (hapus baris ini jika tidak perlu)
    }
    snack(context, 'Pendaftaran berhasil, silakan login');
    Navigator.pop(context, em);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
      bottomNavigationBar: const BottomWave(),
      body: SingleChildScrollView(
          child: Column(children: [
        Stack(children: [
          header(logo(s: 44)),
          SafeArea(child: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context))),
        ]),
        Padding(
            padding: const EdgeInsets.fromLTRB(28, 0, 28, 20),
            child: Column(children: [
              const Text('Daftar', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text('Buat akun ${Store.isStaff ? 'pegawai' : 'mahasiswa'} baru', style: const TextStyle(fontSize: 11, color: Colors.black54)),
              const SizedBox(height: 18),
              TextField(controller: n, textCapitalization: TextCapitalization.words, decoration: deco('Nama Lengkap', Icons.person_outline)),
              const SizedBox(height: 12),
              TextField(controller: i, decoration: deco(Store.isStaff ? 'ID Pegawai' : 'NIM', Icons.badge_outlined)),
              const SizedBox(height: 12),
              TextField(controller: e, keyboardType: TextInputType.emailAddress, decoration: deco('Email/Nomor Telepon', Icons.mail_outline)),
              const SizedBox(height: 12),
              TextField(controller: p, obscureText: hide, decoration: deco('Password', Icons.lock_outline).copyWith(suffixIcon: IconButton(icon: Icon(hide ? Icons.visibility_off : Icons.visibility, size: 20), onPressed: () => setState(() => hide = !hide)))),
              const SizedBox(height: 12),
              TextField(controller: c, obscureText: hide, decoration: deco('Konfirmasi Password', Icons.lock_reset)),
              const SizedBox(height: 22),
              pBtn('Daftar', submit),
              const SizedBox(height: 14),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                const Text('Sudah punya akun? ', style: TextStyle(fontSize: 12)),
                GestureDetector(onTap: () => Navigator.pop(context), child: const Text('Masuk', style: TextStyle(fontSize: 12, color: purple, fontWeight: FontWeight.bold))),
              ]),
            ]))
      ])));
}

// ===================== SHELL (BOTTOM NAV) =====================
class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int i = 0;
  @override
  Widget build(BuildContext context) {
    final staff = Store.isStaff;
    final pages = staff
        ? [StaffHome(), AddBook(), Akun()]
        : [Home(), Riwayat(), Akun()];
    return Scaffold(
        body: IndexedStack(index: i, children: pages),
        bottomNavigationBar: NavigationBar(
            selectedIndex: i,
            backgroundColor: Colors.white,
            elevation: 12,
            shadowColor: purple,
            surfaceTintColor: Colors.transparent,
            indicatorColor: light,
            onDestinationSelected: (v) => setState(() => i = v),
            destinations: [
              const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: purple), label: 'Beranda'),
              NavigationDestination(
                  icon: Icon(staff ? Icons.grid_view : Icons.receipt_long_outlined),
                  selectedIcon: Icon(staff ? Icons.grid_view : Icons.receipt_long, color: purple),
                  label: staff ? 'Menu' : 'Peminjaman'),
              const NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: purple), label: 'Profil'),
            ]));
  }
}

// ===================== MAHASISWA =====================
class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
      child: Column(children: [
        header(Row(children: [
          avatarImg(20),
          const SizedBox(width: 10),
          Text(Store.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          const Spacer(),
          IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.white),
              onPressed: () => snack(context, 'Tidak ada notifikasi baru')),
        ])),
        Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Halo, ${Store.name}!', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const Text('Selamat datang di Perpusku', style: TextStyle(fontSize: 11)),
              const SizedBox(height: 14),
              GestureDetector(
                  onTap: () => go(context, const DaftarBuku(search: true)),
                  child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: softShadow),
                      child: const Row(children: [Icon(Icons.search, size: 18), SizedBox(width: 8), Text('Cari buku...', style: TextStyle(fontSize: 12, color: Colors.black45))]))),
              const SizedBox(height: 14),
              Container(
                  height: 120,
                  width: double.infinity,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Colors.brown.shade900, Colors.brown.shade500]),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [BoxShadow(color: Colors.brown.withOpacity(.3), blurRadius: 14, offset: const Offset(0, 6))]),
                  child: Stack(children: [
                    Positioned.fill(child: asset(Assets.banner, fallback: const SizedBox())),
                    Positioned.fill(child: Container(color: Colors.brown.shade900.withOpacity(.6))),
                    Positioned(right: -10, bottom: -14, child: Icon(Icons.auto_stories, size: 130, color: Colors.white.withOpacity(.15))),
                    const Padding(padding: EdgeInsets.all(18), child: Align(alignment: Alignment.centerLeft, child: Text('Membaca\nMembuat Hidup\nLebih Baik', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15, height: 1.4)))),
                  ])),
              const SizedBox(height: 14),
              Row(children: [stat('Dipinjam', cnt('Dipinjam'), Icons.bookmark_outline), const SizedBox(width: 10), stat('Selesai', cnt('Selesai'), Icons.check_circle_outline), const SizedBox(width: 10), stat('Denda', cnt('Denda'), Icons.warning_amber_rounded)]),
              const SizedBox(height: 14),
              Row(children: [
                const Text('Buku Terbaru', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const Spacer(),
                GestureDetector(onTap: () => go(context, const DaftarBuku()), child: const Text('Lihat Semua >', style: TextStyle(fontSize: 11, color: purple)))
              ]),
              const SizedBox(height: 10),
              SizedBox(
                  height: 195,
                  child: ListView(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      children: Store.books
                          .map((b) => GestureDetector(
                              onTap: () => go(context, DetailBuku(b)),
                              child: Container(
                                  width: 110,
                                  margin: const EdgeInsets.only(right: 14),
                                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    cover(b, w: 110, h: 140),
                                    const SizedBox(height: 8),
                                    Text(b.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                                  ]))))
                          .toList())),
              const SizedBox(height: 16),
              Row(children: [
                const Text('Kategori', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const Spacer(),
                GestureDetector(onTap: () => go(context, const DaftarBuku()), child: const Text('Lihat Semua >', style: TextStyle(fontSize: 11, color: purple)))
              ]),
              const SizedBox(height: 8),
              for (final k in [['Informatika', Icons.computer], ['Sains', Icons.science], ['Sosial', Icons.groups]])
                GestureDetector(
                    onTap: () => go(context, DaftarBuku(cat: k[0] as String)),
                    child: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                        child: Row(children: [
                          Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF5B2FA8), Color(0xFF8A5FD6)]), borderRadius: BorderRadius.circular(12)), child: Icon(k[1] as IconData, size: 18, color: Colors.white)),
                          const SizedBox(width: 14),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(k[0] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)), Text('${Store.books.where((b) => b.cat == k[0]).length} judul buku', style: const TextStyle(fontSize: 10, color: Colors.black54))])),
                          const Icon(Icons.chevron_right, color: purple)
                        ]))),
            ]))
      ]));
}

class DaftarBuku extends StatefulWidget {
  final String cat;
  final bool search;
  const DaftarBuku({super.key, this.cat = 'Semua', this.search = false});
  @override
  State<DaftarBuku> createState() => _DaftarBukuState();
}

class _DaftarBukuState extends State<DaftarBuku> {
  late String cat = widget.cat;
  late bool searching = widget.search;
  String q = '';
  @override
  Widget build(BuildContext context) {
    final list = Store.books.where((b) => (cat == 'Semua' || b.cat == cat) && b.title.toLowerCase().contains(q.toLowerCase())).toList();
    return Scaffold(
        appBar: bar('Daftar Buku', actions: [IconButton(icon: const Icon(Icons.search), onPressed: () => setState(() => searching = !searching))]),
        body: Column(children: [
          if (searching)
            Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: TextField(autofocus: true, onChanged: (v) => setState(() => q = v), decoration: deco('Cari buku...', Icons.search))),
          Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: ['Semua', 'Informatika', 'Sains', 'Sosial'].map((c) => chip(c, cat == c, () => setState(() => cat = c))).toList())),
          Expanded(
              child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: list
                      .map((b) => GestureDetector(
                          onTap: () => go(context, DetailBuku(b)),
                          child: Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                              child: Row(children: [
                                cover(b),
                                const SizedBox(width: 14),
                                Expanded(
                                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text(b.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 6),
                                  Row(children: [
                                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: light, borderRadius: BorderRadius.circular(20)), child: Text(b.cat, style: const TextStyle(fontSize: 10, color: purple, fontWeight: FontWeight.w600))),
                                    const SizedBox(width: 8),
                                    Text('Stok: ${b.stock}', style: TextStyle(fontSize: 10, color: b.stock <= 10 ? Colors.red : Colors.black54)),
                                  ]),
                                ])),
                                const Icon(Icons.chevron_right, color: purple)
                              ]))))
                      .toList()))
        ]));
  }
}

class DetailBuku extends StatelessWidget {
  final Book b;
  const DetailBuku(this.b, {super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, foregroundColor: Colors.black),
      body: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            cover(b, w: 130, h: 170),
            const SizedBox(height: 14),
            Text(b.title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text('Oleh ${b.author}', style: const TextStyle(fontSize: 11, color: Colors.black54)),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [infoChip(Icons.category, b.cat), const SizedBox(width: 8), infoChip(Icons.inventory_2, 'Stok ${b.stock}')]),
            const SizedBox(height: 18),
            const Align(alignment: Alignment.centerLeft, child: Text('Deskripsi', style: TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 6),
            Expanded(child: SingleChildScrollView(child: Text(b.desc, style: const TextStyle(fontSize: 12, height: 1.6, color: Colors.black87)))),
            const SizedBox(height: 12),
            pBtn('Pinjam Buku', () {
              if (b.stock <= 0) {
                snack(context, 'Stok buku habis');
                return;
              }
              go(context, PengaturanPeminjaman(b));
            }),
          ])));
}

class PengaturanPeminjaman extends StatelessWidget {
  final Book b;
  const PengaturanPeminjaman(this.b, {super.key});
  Widget row(IconData i, String a, String v) => Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
      child: Row(children: [CircleAvatar(radius: 14, backgroundColor: purple.withOpacity(.2), child: Icon(i, size: 15, color: purple)), const SizedBox(width: 12), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(a, style: const TextStyle(fontSize: 11)), Text(v, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))])]));

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: bar('Pengaturan Peminjaman'),
      body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            row(Icons.menu_book, 'Batas Maksimal Buku', '3 Buku'),
            row(Icons.timer, 'Lama Waktu Peminjaman', '7 Hari'),
            row(Icons.payments, 'Denda Keterlambatan', 'Rp1.000/Hari'),
            Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                child: const Row(children: [Icon(Icons.info, color: purple), SizedBox(width: 10), Expanded(child: Text('Pastikan mengembalikan buku tepat waktu untuk menghindari denda.', style: TextStyle(fontSize: 11)))])),
            const Spacer(),
            pBtn('Pinjam Buku', () {
              final active = Store.loans.where((l) => l.status == 'Dipinjam' && l.member == Store.name).length;
              if (active >= 3) {
                snack(context, 'Batas maksimal 3 buku tercapai');
                return;
              }
              b.stock--;
              final now = DateTime.now();
              Store.loans.insert(0, Loan(b, now, now.add(const Duration(days: 7)), 'Dipinjam', Store.name));
              goReplace(context, const TerimaKasih());
            }),
          ])));
}

class TerimaKasih extends StatelessWidget {
  const TerimaKasih({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
      body: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(children: [
            const Spacer(),
            TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.elasticOut,
                builder: (_, v, c) => Transform.scale(scale: v, child: c),
                child: asset(Assets.thanks, w: 200, h: 200, fit: BoxFit.contain, fallback: Container(padding: const EdgeInsets.all(30), decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [purple.withOpacity(.25), Colors.transparent])), child: const Icon(Icons.mark_email_read, color: purple, size: 100)))),
            const Text('Terima kasih!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Anda Telah Berhasil\nMelakukan Peminjaman Buku', textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
            const Spacer(),
            pBtn('Kembali Keberanda', () => goReplace(context, const Shell())),
          ])));
}

class Riwayat extends StatefulWidget {
  const Riwayat({super.key});
  @override
  State<Riwayat> createState() => _RiwayatState();
}

class _RiwayatState extends State<Riwayat> {
  String f = 'Semua';
  @override
  Widget build(BuildContext context) {
    final list = Store.loans.where((l) => l.member == Store.name && (f == 'Semua' || l.status == f)).toList();
    return Scaffold(
        appBar: bar('Riwayat Peminjaman'),
        body: Column(children: [
          Padding(padding: const EdgeInsets.all(16), child: Row(children: ['Semua', 'Selesai', 'Dipinjam'].map((c) => chip(c, f == c, () => setState(() => f = c))).toList())),
          Expanded(
              child: list.isEmpty
                  ? empty('Belum ada riwayat peminjaman')
                  : ListView(padding: const EdgeInsets.symmetric(horizontal: 16), children: list.map((l) => LoanTile(l, onTap: () => go(context, DetailBuku(l.book)))).toList()))
        ]));
  }
}

class LoanTile extends StatelessWidget {
  final Loan l;
  final VoidCallback? onTap;
  const LoanTile(this.l, {super.key, this.onTap});
  @override
  Widget build(BuildContext context) {
    final col = l.status == 'Selesai' ? Colors.green.shade200 : l.status == 'Dipinjam' ? Colors.lightGreen.shade200 : Colors.red.shade200;
    return GestureDetector(
        onTap: onTap,
        child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
            child: Row(children: [
              cover(l.book),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.book.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                Text('Dipinjam: ${fmt(l.start)}', style: const TextStyle(fontSize: 10)),
                Text('Kembali: ${fmt(l.due)}', style: const TextStyle(fontSize: 10)),
              ])),
              Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2), decoration: BoxDecoration(color: col, borderRadius: BorderRadius.circular(20)), child: Text(l.status, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: l.status == 'Denda' ? Colors.red.shade900 : Colors.green.shade900)))
            ])));
  }
}

// ===================== AKUN (SHARED) =====================
class Akun extends StatefulWidget {
  const Akun({super.key});
  @override
  State<Akun> createState() => _AkunState();
}

class _AkunState extends State<Akun> {
  Future<void> input(String title, String init, void Function(String) ok, {bool pass = false}) async {
    final c = TextEditingController(text: init);
    await showDialog(
        context: context,
        builder: (_) => AlertDialog(title: Text(title), content: TextField(controller: c, obscureText: pass), actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
              TextButton(
                  onPressed: () {
                    if (c.text.trim().isEmpty) return;
                    ok(c.text.trim());
                    Navigator.pop(context);
                    setState(() {});
                    snack(context, '$title berhasil');
                  },
                  child: const Text('Simpan'))
            ]));
  }

  Widget item(IconData i, String t, VoidCallback f, {Widget? trailing}) => GestureDetector(
      onTap: f,
      child: Container(
          margin: const EdgeInsets.only(bottom: 6),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
          child: Row(children: [
            Container(padding: const EdgeInsets.all(7), decoration: BoxDecoration(color: t == 'Logout' ? Colors.red.shade50 : light, borderRadius: BorderRadius.circular(10)), child: Icon(i, size: 18, color: t == 'Logout' ? Colors.red : purple)),
            const SizedBox(width: 12),
            Expanded(child: Text(t, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: t == 'Logout' ? Colors.red : Colors.black87))),
            trailing ?? const Icon(Icons.chevron_right, size: 18, color: Colors.black38)
          ])));

  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: bar('Pengaturan Akun'),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(children: [
            Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(shape: BoxShape.circle, gradient: const LinearGradient(colors: [Color(0xFF4A2490), Color(0xFF9A78E0)]), boxShadow: softShadow), child: avatarImg(42)),
            const SizedBox(height: 8),
            Text(Store.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('ID: ${Store.id}', style: const TextStyle(fontSize: 11)),
            const SizedBox(height: 20),
            item(Icons.person_outline, 'Ubah Profil', () => input('Ubah Profil', Store.name, (v) { Store.name = v; Store.current?['name'] = v; })),
            item(Icons.lock_outline, 'Ubah Password', () => input('Ubah Password', '', (v) => Store.current?['pass'] = v, pass: true)),
            item(Icons.notifications_none, 'Notifikasi', () => setState(() => Store.notif = !Store.notif),
                trailing: Switch(value: Store.notif, activeColor: purple, onChanged: (v) => setState(() => Store.notif = v))),
            item(Icons.info_outline, 'Informasi Akun', () => showDialog(context: context, builder: (_) => AlertDialog(title: const Text('Informasi Akun'), content: Text('Nama: ${Store.name}\nID: ${Store.id}\nPeran: ${Store.isStaff ? 'Petugas' : 'Mahasiswa'}'), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))]))),
            item(Icons.logout, 'Logout', () { Store.current = null; goReplace(context, const Welcome()); }, trailing: const SizedBox()),
          ])));
}

// ===================== PETUGAS =====================
class StaffHome extends StatelessWidget {
  const StaffHome({super.key});
  Widget tile(BuildContext c, String t, IconData i, Widget p) => GestureDetector(
      onTap: () => go(c, p),
      child: Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF5B2FA8), Color(0xFF8A5FD6)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: purple.withOpacity(.3), blurRadius: 10, offset: const Offset(0, 4))]), child: Icon(i, color: Colors.white, size: 26)), const SizedBox(height: 12), Text(t, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600))])));

  @override
  Widget build(BuildContext context) => Column(children: [
        header(Column(children: [logo(s: 40), const Text('Petugas', style: TextStyle(color: Colors.white, fontSize: 11))])),
        Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(children: [
              avatarImg(20),
              const SizedBox(width: 10),
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Halo, Petugas', style: TextStyle(fontWeight: FontWeight.bold)), Text('Selamat datang di Perpusku', style: TextStyle(fontSize: 10))])
            ])),
        Expanded(
            child: GridView.count(
                padding: const EdgeInsets.all(20),
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                children: [
              tile(context, 'Kelola Buku', Icons.menu_book, const KelolaBuku()),
              tile(context, 'Kelola Anggota', Icons.groups, const KelolaAnggota()),
              tile(context, 'Transaksi\nPeminjaman', Icons.receipt_long, const Transaksi()),
              tile(context, 'Laporan', Icons.bar_chart, const Laporan()),
            ]))
      ]);
}

class AddBook extends StatefulWidget {
  const AddBook({super.key});
  @override
  State<AddBook> createState() => _AddBookState();
}

class _AddBookState extends State<AddBook> {
  final t = TextEditingController(), a = TextEditingController(), s = TextEditingController();
  String cat = 'Informatika';
  @override
  Widget build(BuildContext context) => Scaffold(
      appBar: bar('Tambah Buku'),
      body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(children: [
            GestureDetector(
                onTap: () => snack(context, 'Pilih gambar (opsional)'),
                child: Container(
                    height: 100,
                    width: double.infinity,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                    child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.camera_alt, color: purple, size: 32), Text('Pilih Gambar', style: TextStyle(fontSize: 12)), Text('(opsional)', style: TextStyle(fontSize: 10))]))),
            const SizedBox(height: 14),
            TextField(controller: t, decoration: deco('Judul Buku', Icons.book_outlined)),
            const SizedBox(height: 10),
            TextField(controller: a, decoration: deco('Penulis', Icons.person_outline)),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
                value: cat,
                decoration: deco('Kategori', Icons.category_outlined),
                items: ['Informatika', 'Sains', 'Sosial'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => cat = v!)),
            const SizedBox(height: 10),
            TextField(controller: s, keyboardType: TextInputType.number, decoration: deco('Stok', Icons.inventory_2_outlined)),
            const SizedBox(height: 20),
            pBtn('Tambah Buku', () {
              final st = int.tryParse(s.text);
              if (t.text.trim().isEmpty || a.text.trim().isEmpty || st == null) {
                snack(context, 'Lengkapi judul, penulis, dan stok');
                return;
              }
              Store.books.add(Book(t.text.trim(), a.text.trim(), cat, st, Colors.indigo.shade300));
              t.clear();
              a.clear();
              s.clear();
              snack(context, 'Buku berhasil ditambahkan');
            }, icon: const Icon(Icons.add, size: 18)),
          ])));
}

class KelolaBuku extends StatefulWidget {
  const KelolaBuku({super.key});
  @override
  State<KelolaBuku> createState() => _KelolaBukuState();
}

class _KelolaBukuState extends State<KelolaBuku> {
  String q = '';
  void edit(Book b) {
    final t = TextEditingController(text: b.title), s = TextEditingController(text: '${b.stock}');
    showDialog(
        context: context,
        builder: (_) => AlertDialog(title: const Text('Edit Buku'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: t), TextField(controller: s, keyboardType: TextInputType.number)]), actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
              TextButton(
                  onPressed: () {
                    b.title = t.text;
                    b.stock = int.tryParse(s.text) ?? b.stock;
                    Navigator.pop(context);
                    setState(() {});
                  },
                  child: const Text('Simpan'))
            ]));
  }

  void del(Book b) => showDialog(
      context: context,
      builder: (_) => AlertDialog(title: const Text('Hapus buku?'), content: Text(b.title), actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            TextButton(
                onPressed: () {
                  Store.books.remove(b);
                  Navigator.pop(context);
                  setState(() {});
                },
                child: const Text('Hapus'))
          ]));

  @override
  Widget build(BuildContext context) {
    final l = Store.books.where((b) => b.title.toLowerCase().contains(q.toLowerCase())).toList();
    return Scaffold(
        appBar: bar('Kelola Buku'),
        body: Column(children: [
          Padding(padding: const EdgeInsets.all(16), child: TextField(onChanged: (v) => setState(() => q = v), decoration: deco('Cari buku...', Icons.search))),
          Expanded(
              child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: l
                      .map((b) => Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                          child: Row(children: [
                            cover(b, w: 40, h: 54),
                            const SizedBox(width: 10),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(b.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)), Text(b.cat, style: const TextStyle(fontSize: 10))])),
                            IconButton(icon: const Icon(Icons.edit, size: 18, color: purple), onPressed: () => edit(b)),
                            IconButton(icon: const Icon(Icons.delete, size: 18, color: Colors.redAccent), onPressed: () => del(b)),
                          ])))
                      .toList()))
        ]));
  }
}

class KelolaAnggota extends StatefulWidget {
  const KelolaAnggota({super.key});
  @override
  State<KelolaAnggota> createState() => _KelolaAnggotaState();
}

class _KelolaAnggotaState extends State<KelolaAnggota> {
  String q = '';
  @override
  Widget build(BuildContext context) {
    final l = Store.members.where((m) => m['n']!.toLowerCase().contains(q.toLowerCase())).toList();
    return Scaffold(
        appBar: bar('Kelola Anggota'),
        body: Column(children: [
          Padding(padding: const EdgeInsets.all(16), child: TextField(onChanged: (v) => setState(() => q = v), decoration: deco('Cari Anggota...', Icons.search))),
          Expanded(
              child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: l
                      .map((m) => GestureDetector(
                          onTap: () {
                            final loans = Store.loans.where((x) => x.member == m['n']).toList();
                            showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                    title: Text(m['n']!),
                                    content: Text('NIM: ${m['nim']}\nTotal peminjaman: ${loans.length}\nSedang dipinjam: ${loans.where((x) => x.status == 'Dipinjam').length}'),
                                    actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))]));
                          },
                          child: Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                              child: Row(children: [
                                const CircleAvatar(radius: 14, backgroundColor: purple, child: Icon(Icons.person, size: 16, color: Colors.white)),
                                const SizedBox(width: 10),
                                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(m['n']!, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)), Text('NIM. ${m['nim']}', style: const TextStyle(fontSize: 10))])),
                                const Icon(Icons.chevron_right)
                              ]))))
                      .toList()))
        ]));
  }
}

class Transaksi extends StatefulWidget {
  const Transaksi({super.key});
  @override
  State<Transaksi> createState() => _TransaksiState();
}

class _TransaksiState extends State<Transaksi> {
  bool pinjam = true;
  @override
  Widget build(BuildContext context) {
    final l = Store.loans.where((x) => pinjam ? x.status != 'Selesai' : x.status == 'Selesai').toList();
    return Scaffold(
        appBar: bar('Transaksi Peminjaman'),
        body: Column(children: [
          Padding(padding: const EdgeInsets.all(16), child: Row(children: [chip('Peminjaman', pinjam, () => setState(() => pinjam = true)), chip('Pengembalian', !pinjam, () => setState(() => pinjam = false))])),
          Expanded(
              child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: l
                      .map((x) => LoanTile(x, onTap: () {
                            if (x.status == 'Selesai') return;
                            showDialog(
                                context: context,
                                builder: (_) => AlertDialog(title: const Text('Konfirmasi Pengembalian'), content: Text('${x.book.title}\noleh ${x.member}'), actions: [
                                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                                      TextButton(
                                          onPressed: () {
                                            x.status = 'Selesai';
                                            x.book.stock++;
                                            Navigator.pop(context);
                                            setState(() {});
                                          },
                                          child: const Text('Kembalikan'))
                                    ]));
                          }))
                      .toList()))
        ]));
  }
}

class Laporan extends StatefulWidget {
  const Laporan({super.key});
  @override
  State<Laporan> createState() => _LaporanState();
}

class _LaporanState extends State<Laporan> {
  String f = 'Bulanan';
  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final l = Store.loans.where((x) => f == 'Semua' || (f == 'Tahunan' ? x.start.year == now.year : x.start.year == now.year && x.start.month == now.month)).toList();
    final last = Store.loans.isNotEmpty ? Store.loans.first : null;
    Widget r(String a, String b) => Padding(padding: const EdgeInsets.all(8), child: Row(children: [Expanded(child: Text(a, style: const TextStyle(fontSize: 11))), Text(b, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600))]));
    return Scaffold(
        appBar: bar('Laporan'),
        body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: ['Bulanan', 'Tahunan', 'Semua'].map((c) => chip(c, f == c, () => setState(() => f = c))).toList()),
              const SizedBox(height: 16),
              Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: softShadow, border: Border.all(color: light, width: 1.5)),
                  child: Column(children: [const Icon(Icons.bar_chart, color: purple, size: 60), Text('${l.length}', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)), const Text('Total Peminjaman', style: TextStyle(fontSize: 11))])),
              const SizedBox(height: 16),
              const Text('Detail Laporan', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (last != null)
                Container(
                    decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
                    child: Column(children: [r('Buku Terkeluar', last.book.title), r('Anggota Terbanyak', last.member), r('Tanggal Terakhir', fmt(last.start))]))
            ])));
  }
}