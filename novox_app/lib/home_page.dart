import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        toolbarHeight: 100,
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 22, 55, 72),
        title: const Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundImage: AssetImage("assets/images/sandra.png"),
            ),
            SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Good morning...",
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
                Text(
                  "Sarah Johnson",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: const [
          Icon(Icons.logout_rounded, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            "My Appointments",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          AppointmentCard(
            title: "Deep Cleansing Facial",
            client: "Akarsh KK",
            bookingId: "BK2507300003",
            date: "Fri, Aug 22, 2025 at 12:30 AM",
            price: "AED 150",
            status: "Confirmed",
          ),
          SizedBox(height: 20),
          Text(
            "Next Appointments",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          AppointmentCard(
            title: "Deep Cleansing Facial",
            client: "Akarsh KK",
            bookingId: "BK2507300003",
            date: "Sat, Aug 23, 2025 at 11:30 AM",
            price: "AED 250",
            status: "Confirmed",
          ),
        ],
      ),
    );
  }
}

class AppointmentCard extends StatelessWidget {
  final String title, client, bookingId, date, price, status;

  AppointmentCard({
    required this.title,
    required this.client,
    required this.bookingId,
    required this.date,
    required this.price,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "Client: $client - 60 mins",
              style: TextStyle(color: Colors.black54),
            ),
            SizedBox(height: 10),
            Text(
              "Booking: $bookingId - Total: 60 mins",
              style: TextStyle(color: Colors.blue),
            ),
            SizedBox(height: 5),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.black54),
                SizedBox(width: 5),
                Text(date, style: TextStyle(color: Colors.black54)),
              ],
            ),
            SizedBox(height: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(price, style: TextStyle(fontWeight: FontWeight.bold)),
                Chip(
                  label: Text(status),
                  backgroundColor: Colors.purple[55],
                  labelStyle: TextStyle(color: Colors.purple),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
