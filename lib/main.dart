
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const BestNetApp());
}

const Color forestGreen = Color(0xFF183B29);
const Color lightGreen = Color(0xFF83B95B);
const Color blackColor = Color(0xFF090909);

const String loginUrl = 'http://172.20.0.1';
const String quranDownloadUrl =
    'https://www.mediafire.com/file/plc3c8ukhme2hdb/قرآن+كريم+1.0.0.apk/file';

class BestNetApp extends StatelessWidget {
  const BestNetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'شبكة الأفضل نت',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: forestGreen),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> openExternal(String value) async {
    final Uri uri = Uri.parse(value);
    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح الرابط')),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذر فتح الرابط')),
        );
      }
    }
  }


  void showInfoSheet(String title, Widget child) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.75,
            ),
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  title,
                  style: const TextStyle(
                    color: forestGreen,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                Flexible(
                  child: SingleChildScrollView(child: child),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget serviceCircle(String title, IconData icon, VoidCallback onTap) {
    return SizedBox(
      width: 145,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(60),
        child: Column(
          children: <Widget>[
            Container(
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: lightGreen, width: 1.6),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(icon, color: forestGreen, size: 27),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: forestGreen,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget pricesTable() {
    const List<List<String>> rows = <List<String>>[
      <String>['الفئة', 'الوقت', 'الرصيد', 'الصلاحية'],
      <String>['200', 'مفتوح', '650 ميجا', '1 يوم'],
      <String>['300', 'مفتوح', '1 جيجا', '2 أيام'],
      <String>['500', 'مفتوح', '1900 ميجا', '5 أيام'],
      <String>['1000', 'مفتوح', '3.5 جيجا', '10 أيام'],
      <String>['3000', 'مفتوح', '15000 جيجا', 'شهر'],
      <String>['5000', 'مفتوح', '25000 جيجا', 'شهر'],
    ];

    return Container(
      decoration: BoxDecoration(
        color: blackColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: <Widget>[
          for (int rowIndex = 0; rowIndex < rows.length; rowIndex++)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 3),
              decoration: BoxDecoration(
                color: rowIndex == 0
                    ? const Color(0xFF292929)
                    : blackColor,
                border: const Border(
                  bottom: BorderSide(color: Colors.white, width: 1),
                ),
              ),
              child: Row(
                children: <Widget>[
                  for (int columnIndex = 0;
                      columnIndex < rows[rowIndex].length;
                      columnIndex++)
                    Expanded(
                      child: Text(
                        rows[rowIndex][columnIndex],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: rowIndex == 0 ? 12 : 13,
                          fontWeight: rowIndex == 0 || columnIndex == 0
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: Container(
            margin: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFF242424), width: 4),
            ),
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: CustomPaint(painter: BackgroundRibbonPainter()),
                ),
                ListView(
                  padding: const EdgeInsets.fromLTRB(17, 24, 17, 22),
                  children: <Widget>[
                    const Text(
                      'شبكة',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: forestGreen,
                        fontSize: 48,
                        fontWeight: FontWeight.w900,
                        height: 1.05,
                      ),
                    ),
                    const Text(
                      'الأفضل نت',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 34,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'مرحباً بك في شبكة الأفضل نت',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: forestGreen,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: <Color>[
                            Color(0xFFBFC8C1),
                            forestGreen,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Text(
                        'استعلام عن الكرت اضغط هنا ⬇️',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 23),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 60,
                      child: OutlinedButton.icon(
                        onPressed: () => openExternal(loginUrl),
                        icon: const Icon(
                          Icons.chevron_left,
                          size: 31,
                          color: forestGreen,
                        ),
                        label: const Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            color: forestGreen,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Colors.white,
                          side: const BorderSide(
                            color: lightGreen,
                            width: 2,
                          ),
                          shape: const StadiumBorder(),
                          elevation: 3,
                        ),
                      ),
                    ),
                    const SizedBox(height: 27),
                    Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(242),
                        borderRadius: BorderRadius.circular(21),
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: Column(
                        children: <Widget>[
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: <Color>[
                                  Color(0xFFB9C3BC),
                                  forestGreen,
                                ],
                              ),
                              borderRadius: BorderRadius.circular(21),
                            ),
                            child: const Text(
                              'خدمات الشبكة والقرآن الكريم',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Wrap(
                            alignment: WrapAlignment.spaceEvenly,
                            spacing: 5,
                            runSpacing: 18,
                            children: <Widget>[
                              serviceCircle(
                                'الأسعار',
                                Icons.price_change,
                                () => showInfoSheet(
                                  'أسعار البطاقات',
                                  pricesTable(),
                                ),
                              ),
                              serviceCircle(
                                'تنزيل قرآن مجاناً',
                                Icons.menu_book_rounded,
                                () => openExternal(quranDownloadUrl),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '© المطور BASHAR',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: forestGreen, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BackgroundRibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..style = PaintingStyle.fill;

    final Path topShape = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * 0.58, 0)
      ..lineTo(size.width * 0.19, size.height * 0.32)
      ..lineTo(0, size.height * 0.50)
      ..close();

    paint.color = const Color(0xFF151515);
    canvas.drawPath(topShape, paint);

    final Path diagonalBand = Path()
      ..moveTo(0, size.height * 0.35)
      ..lineTo(size.width * 0.12, size.height * 0.46)
      ..lineTo(size.width, size.height * 0.98)
      ..lineTo(size.width, size.height * 0.90)
      ..lineTo(size.width * 0.16, size.height * 0.39)
      ..close();

    paint.color = const Color(0xFFBDBDBD).withAlpha(158);
    canvas.drawPath(diagonalBand, paint);

    final Path bottomShape = Path()
      ..moveTo(0, size.height * 0.89)
      ..quadraticBezierTo(
        size.width * 0.20,
        size.height * 0.78,
        size.width * 0.40,
        size.height * 0.91,
      )
      ..lineTo(size.width * 0.52, size.height)
      ..lineTo(0, size.height)
      ..close();

    paint.color = const Color(0xFF171717);
    canvas.drawPath(bottomShape, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
