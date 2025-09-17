import 'package:flutter/material.dart';
import 'package:novox_app/attendence_.dart';
import 'package:novox_app/home_page.dart';

class Bottomnav extends StatefulWidget {
  Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _HomePageState();
}

class _HomePageState extends State<Bottomnav> {
  int selectedIndex = 0;

  List<Widget> pages = [
    HomePage(),
    AttendancePage()
   
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: selectedIndex == 0,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && selectedIndex != 0) {
            setState(() {
              selectedIndex = 0;
            });
          }
        },
        child: Scaffold(
            body: pages[selectedIndex],
            bottomNavigationBar: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: selectedIndex,
           

              onTap: (int index) {
                setState(() {
                  selectedIndex = index;
                });
              },

              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.calendar_month)),
                BottomNavigationBarItem(
                    icon: Icon(Icons.access_alarm)),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline_sharp),
                    ),
               
              ],
            )));
  }
}
