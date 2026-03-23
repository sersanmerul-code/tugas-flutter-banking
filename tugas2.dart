import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isHidden = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: const Color(0xFF00529C),
        title: const Text("BRI Mobile"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          // 🔵 HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF00529C),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // 🏦 LOGO + NAMA
                const Row(
                  children: [
                    Icon(Icons.account_balance, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      "Bank BRI",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                const Text(
                  "Halo, Akmal",
                  style: TextStyle(color: Colors.white),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Saldo Rekening",
                  style: TextStyle(color: Colors.white70),
                ),

                Row(
                  children: [
                    Text(
                      isHidden ? "Rp ******" : "Rp 10.000.000",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          isHidden = !isHidden;
                        });
                      },
                      icon: Icon(
                        isHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // 🟦 MENU
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                menuItem(Icons.send, "Transfer"),
                menuItem(Icons.phone_android, "Pulsa"),
                menuItem(Icons.flash_on, "Listrik"),
                menuItem(Icons.account_balance_wallet, "Top Up"),
                menuItem(Icons.payment, "Bayar"),
                menuItem(Icons.qr_code, "QRIS"),
                menuItem(Icons.history, "Mutasi"),
                menuItem(Icons.more_horiz, "Lainnya"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 📋 TRANSAKSI
          Expanded(
            child: ListView(
              children: const [
                ListTile(
                  leading: Icon(Icons.monetization_on, color: Color(0xFF00529C)),
                  title: Text("Transfer ke Budi"),
                  trailing: Text("- Rp 200.000",
                      style: TextStyle(color: Colors.red)),
                ),
                ListTile(
                  leading: Icon(Icons.monetization_on, color: Color(0xFF00529C)),
                  title: Text("Beli Pulsa"),
                  trailing: Text("- Rp 50.000",
                      style: TextStyle(color: Colors.red)),
                ),
                ListTile(
                  leading: Icon(Icons.monetization_on, color: Color(0xFF00529C)),
                  title: Text("Gaji Masuk"),
                  trailing: Text("+ Rp 5.000.000",
                      style: TextStyle(color: Colors.green)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // 🔥 MENU
  Widget menuItem(IconData icon, String text) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$text diklik")),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: const Color(0xFF00529C),
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Text(text, style: const TextStyle(fontSize: 12))
        ],
      ),
    );
  }
}
