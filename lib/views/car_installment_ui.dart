import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CarInstallmentUi extends StatefulWidget {
  const CarInstallmentUi({super.key});

  @override
  State<CarInstallmentUi> createState() => _CarInstallmentUiState();
}

class _CarInstallmentUiState extends State<CarInstallmentUi> {
  final carCtrl = TextEditingController();
  final interestCtrl = TextEditingController();

  int downPercent = 10;
  int month = 24;

  double result = 0;

  final formatter = NumberFormat("#,##0.00");

  void calculate() {
    if (carCtrl.text.isEmpty || interestCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("กรุณากรอกข้อมูลให้ครบ"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    double carPrice = double.parse(carCtrl.text);
    double interest = double.parse(interestCtrl.text);

    double principal = carPrice - (carPrice * downPercent / 100);

    double totalInterest = principal * (interest / 100) * (month / 12);

    result = (principal + totalInterest) / month;

    setState(() {});
  }

  void reset() {
    carCtrl.clear();
    interestCtrl.clear();
    downPercent = 10;
    month = 24;
    result = 0;

    setState(() {});
  }

  Widget radioItem(int value) {
    return Row(
      children: [
        Radio<int>(
          value: value,
          groupValue: downPercent,
          activeColor: const Color(0xFF1C69D4),
          onChanged: (v) => setState(() => downPercent = v!),
        ),
        Text(
          "$value%",
          style: const TextStyle(color: Colors.white),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("BMW ผ่อนรถ"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 👉 รูปรถ (คุณใส่เอง)
            Container(
              height: 160,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    /// รูปพื้นหลัง
                    Image.asset(
                      "assets/images/BMW2.jpg",
                      fit: BoxFit.cover,
                    ),

                    /// overlay มืด
                    Container(
                      color: Colors.black.withOpacity(0.35),
                    ),

                    /// ข้อความ
                    const Positioned(
                      left: 16,
                      bottom: 16,
                      child: Text(
                        "คำนวณค่างวดรถ",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: carCtrl,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "ราคารถ (บาท)",
              ),
            ),

            const SizedBox(height: 16),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "จำนวนเงินดาวน์ (%)",
                style: TextStyle(color: Colors.white70),
              ),
            ),

            Wrap(
              children: [
                radioItem(10),
                radioItem(20),
                radioItem(30),
                radioItem(40),
                radioItem(50),
              ],
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<int>(
              dropdownColor: const Color(0xFF1B1B22),
              value: month,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "ระยะเวลาผ่อน (เดือน)",
              ),
              items: const [24, 36, 48, 60, 72]
                  .map(
                    (m) => DropdownMenuItem(
                      value: m,
                      child: Text("$m เดือน"),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => month = v!),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: interestCtrl,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "อัตราดอกเบี้ย (%/ปี)",
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: calculate,
                    child: const Text("คำนวณ"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: reset,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                    ),
                    child: const Text("รีเซ็ต"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1B1B22),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text(
                    "ค่างวดรถต่อเดือนที่ต้องจ่าย",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    formatter.format(result),
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1C69D4),
                    ),
                  ),
                  const Text(
                    "บาท / เดือน",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
