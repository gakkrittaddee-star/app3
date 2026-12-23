
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= THEME =================

const Color purple = Color(0xFF9B7EDE);
const Color pink = Color(0xFFF3A6CB);
const Color lightPurple = Color(0xFFF3EDFF);
const Color darkPurple = Color(0xFF59427F);
const Color lightPink = Color(0xFFFFEEF6);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: lightPurple,
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: darkPurple,
          centerTitle: true,
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// ================= BACKGROUND =================

Widget pastelBackground(Widget child) {
  return Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color(0xFFF3EDFF),
          Color(0xFFFFEEF6),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: child,
  );
}

// ================= MENU PAGE =================

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Calculator",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: pastelBackground(
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 20),

                const Icon(
                  Icons.calculate_rounded,
                  size: 65,
                  color: purple,
                ),

                const SizedBox(height: 15),

                const Text(
                  "Hello!",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: darkPurple,
                  ),
                ),

                const Text(
                  "เลือกเครื่องมือที่ต้องการใช้งาน",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 35),

                // ปุ่มคำนวณพื้นที่

                menuButton(
                  context,
                  title: "คำนวณพื้นที่สี่เหลี่ยม",
                  subtitle: "คำนวณจากความกว้าง × ความยาว",
                  icon: Icons.crop_square_rounded,
                  color: purple,
                  page: const Calculate1Page(),
                ),

                const SizedBox(height: 20),

                // ปุ่มแปลง KG เป็น LB

                menuButton(
                  context,
                  title: "กิโลกรัมเป็นปอนด์",
                  subtitle: "แปลงน้ำหนัก KG → LB",
                  icon: Icons.monitor_weight_rounded,
                  color: pink,
                  page: const KgToPoundPage(),
                ),

                const Spacer(),

                const Center(
                  child: Text(
                    "♡ HAVE A NICE DAY ♡",
                    style: TextStyle(
                      color: darkPurple,
                      letterSpacing: 2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= MENU BUTTON =================

Widget menuButton(
    BuildContext context, {
      required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      required Widget page,
    }) {
  return InkWell(
    borderRadius: BorderRadius.circular(22),
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => page,
        ),
      );
    },
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.20),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [

          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: color.withOpacity(0.18),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              size: 35,
              color: color,
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: darkPurple,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios_rounded,
            color: purple,
            size: 18,
          ),
        ],
      ),
    ),
  );
}

// ================= PAGE 2 : AREA =================

class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() =>
      _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {

  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  void calculate() {
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      area = w * l;
    });
  }

  @override
  void dispose() {
    widthController.dispose();
    lengthController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Area Calculator",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: pastelBackground(
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [

                const Icon(
                  Icons.crop_square_rounded,
                  size: 75,
                  color: purple,
                ),

                const SizedBox(height: 15),

                const Text(
                  "พื้นที่สี่เหลี่ยม",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: darkPurple,
                  ),
                ),

                const Text(
                  "Rectangle Area Calculator",
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 30),

                // RESULT CARD

                resultCard(
                  title: "ผลลัพธ์พื้นที่",
                  value: area.toStringAsFixed(2),
                  unit: "ตารางเมตร (m²)",
                  icon: Icons.square_foot_rounded,
                  color: purple,
                ),

                const SizedBox(height: 25),

                // INPUT WIDTH

                inputField(
                  controller: widthController,
                  label: "ความกว้าง (เมตร)",
                  icon: Icons.looks_one_rounded,
                ),

                const SizedBox(height: 18),

                // INPUT LENGTH

                inputField(
                  controller: lengthController,
                  label: "ความยาว (เมตร)",
                  icon: Icons.looks_two_rounded,
                ),

                const SizedBox(height: 25),

                // CALCULATE BUTTON

                calculateButton(
                  onPressed: calculate,
                ),

                const SizedBox(height: 15),

                const Text(
                  "สูตร : กว้าง × ยาว",
                  style: TextStyle(
                    color: darkPurple,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= PAGE 3 : KG TO LB =================

class KgToPoundPage extends StatefulWidget {
  const KgToPoundPage({super.key});

  @override
  State<KgToPoundPage> createState() =>
      _KgToPoundPageState();
}

class _KgToPoundPageState extends State<KgToPoundPage> {

  final kgController = TextEditingController();

  double kg = 0;
  double pound = 0;

  void calculate() {
    kg = double.tryParse(kgController.text) ?? 0;

    setState(() {
      pound = kg * 2.20462;
    });
  }

  @override
  void dispose() {
    kgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "KG to LB",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: pastelBackground(
        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [

                const Icon(
                  Icons.monitor_weight_rounded,
                  size: 75,
                  color: pink,
                ),

                const SizedBox(height: 15),

                const Text(
                  "แปลงกิโลกรัมเป็นปอนด์",
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: darkPurple,
                  ),
                ),

                const Text(
                  "Weight Converter",
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 30),

                // RESULT CARD

                resultCard(
                  title: "ผลลัพธ์น้ำหนัก",
                  value: pound.toStringAsFixed(2),
                  unit: "ปอนด์ (LB)",
                  icon: Icons.scale_rounded,
                  color: pink,
                ),

                const SizedBox(height: 25),

                // INPUT KG

                inputField(
                  controller: kgController,
                  label: "น้ำหนัก (กิโลกรัม)",
                  icon: Icons.monitor_weight_rounded,
                ),

                const SizedBox(height: 25),

                // CALCULATE BUTTON

                calculateButton(
                  onPressed: calculate,
                ),

                const SizedBox(height: 15),

                const Text(
                  "สูตร : KG × 2.20462",
                  style: TextStyle(
                    color: darkPurple,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================= RESULT CARD =================

Widget resultCard({
  required String title,
  required String value,
  required String unit,
  required IconData icon,
  required Color color,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(25),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          color,
          color.withOpacity(0.75),
        ],
      ),
      borderRadius: BorderRadius.circular(25),
      boxShadow: [
        BoxShadow(
          color: color.withOpacity(0.30),
          blurRadius: 15,
          offset: const Offset(0, 7),
        ),
      ],
    ),
    child: Column(
      children: [

        Icon(
          icon,
          color: Colors.white,
          size: 35,
        ),

        const SizedBox(height: 12),

        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 12),

        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 35,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          unit,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ],
    ),
  );
}

// ================= INPUT FIELD =================

Widget inputField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
}) {
  return TextField(
    controller: controller,
    keyboardType: const TextInputType.numberWithOptions(
      decimal: true,
    ),
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: purple,
      ),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: Color(0xFFE5D8FA),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(
          color: purple,
          width: 2,
        ),
      ),
    ),
  );
}

// ================= CALCULATE BUTTON =================

Widget calculateButton({
  required VoidCallback onPressed,
}) {
  return SizedBox(
    width: double.infinity,
    height: 55,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: darkPurple,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
      child: const Text(
        "คำนวณ",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}
