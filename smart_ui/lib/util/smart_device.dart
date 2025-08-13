import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SmartDevice extends StatelessWidget {
  final String smartdevice;
  final String iconpath;
  final bool powerOn;
  void Function(bool)? onChanged;
  SmartDevice({
    super.key,
    required this.iconpath,
    required this.powerOn,
    required this.smartdevice,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          color: powerOn ? Colors.grey[800] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.symmetric(vertical: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            //icon,
            Image.asset(
              iconpath,
              height: 65,
              color: powerOn ? Colors.white : Colors.black,
            ),
            // smrt de +
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 25.0),
                    child: Text(
                      smartdevice,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: powerOn ? Colors.white : Colors.black,
                      ),
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: pi / 2,

                  child: CupertinoSwitch(value: powerOn, onChanged: onChanged),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
