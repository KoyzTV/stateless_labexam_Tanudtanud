import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              print("Logout clicked");
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Add Subject Clicked!");
        },
        child: const Icon(Icons.add),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            const Row(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage("assets/sample.jpg"),
                ),
                SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "John Eric W. Tanudtanud",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("ID: 533746"),
                    Text("BSIT 3RD YEAR"),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Contact Information
            const Card(
              elevation: 3,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.email),
                    title: Text("johnericwtanudtanud@gmail.com"),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone),
                    title: Text("09736232321"),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.home),
                    title: Text("Ula Tugbok, Davao City, Philippines"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Subjects",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Subject Cards
            buildSubjectCard(
              "Mobile App Development",
              "Mr. Kim",
              "Mon/Wed 6:00 - 12:00 PM",
            ),

            buildSubjectCard(
              "Database Systems",
              "Mrs. Clark",
              "Tue/Thu 1:00 - 4:30 PM",
            ),

            buildSubjectCard(
              "Operating Systems",
              "Dr. Reyes",
              "Fri 8:00 - 11:00 AM",
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSubjectCard(
    String subject,
    String instructor,
    String schedule,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 125,
      child: Card(
        margin: const EdgeInsets.only(bottom: 10),
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                subject,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Text(
                "Instructor: $instructor",
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(height: 4),
              Text(
                "Schedule: $schedule",
                style: const TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
