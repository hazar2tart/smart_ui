import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_ui/util/smart_device.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List mySmartDevices = [
    // smrt ,icon
    ["smart lifgt", "assets/light.jpg", true],
    ["smart Ac", "assets/air.jpg", true],
    ["smart Tv", "assets/smart_tv.jpg", true],
    ["smart Fan", "assets/fan.png", true],
  ];
  //power
  void powerSwitchchChanged(bool Value, int index) {
    setState(() {
      mySmartDevices[index][2] = Value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //cus appbar
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40.0,
                vertical: 25,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //menu
                  Image.asset(
                    'assets/menu.png',
                    height: 45,
                    color: Colors.grey[800],
                  ),
                  //acc icon
                  Icon(Icons.person, size: 45, color: Colors.grey[800]),
                ],
              ),
            ),

            const SizedBox(height: 20),
            //welcome
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome home",
                    style: TextStyle(fontSize: 20, color: Colors.grey[700]),
                  ),
                  Text(
                    "HAZAR TARTOUSIS",
                    style: GoogleFonts.bebasNeue(fontSize: 72),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Divider(color: Colors.grey[400], thickness: 1),
            ),
            //smrt device
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "Smart Devices",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Colors.grey[800],
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                //   physics: NeverScrollableScrollPhysics(),
                itemCount: mySmartDevices.length,
                padding: EdgeInsets.all(25),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1 / 1.3,
                ),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SmartDevice(
                      iconpath: mySmartDevices[index][1],
                      powerOn: mySmartDevices[index][2],
                      smartdevice: mySmartDevices[index][0],
                      onChanged: (value) => powerSwitchchChanged(value, index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
