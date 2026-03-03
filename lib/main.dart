import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Info App',
      theme: ThemeData(
        primarySwatch: Colors.green,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(15),
            minimumSize: const Size(100, 40),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontSize: 16),
          bodyMedium: TextStyle(fontSize: 14, color:Colors.grey)
        )
      ),

      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

/*class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Student Card'),
        backgroundColor:  Colors.blue,
        centerTitle: true,
        actions: [IconButton(
          icon: Icon(Icons.settings),
          onPressed: (){ print('setting pressed');

          },)],
      ),
      body: Center(
        child: Text(" Welcome to my first app!"),
      ),
      //FAB
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          print('FAB pressed');
          },
          child: Icon(Icons.add),
          ),
          //BUTTOM NAVUGATION BAR
          bottomNavigationBar: BottomNavigationBar(
            items:[BottomNavigationBarItem(
              icon:Icon( Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile"
              ),
            ],
            ),
     );  
  }
}*/
//next tutorial
class PrintedPhoto extends StatelessWidget {
  // These values are FINAL - they cannot change
  final String personName;
  final String dateTaken;
  const PrintedPhoto({
    super.key,
    required this.personName,
    required this.dateTaken,
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [Text("Person: $personName"), Text("Date: $dateTaken")],
    );
  }
}

//next tutorial
class Whiteboard extends StatefulWidget {
  const Whiteboard({super.key});
  @override
  State<Whiteboard> createState() => _WhiteboardState();
}

class _WhiteboardState extends State<Whiteboard> {
  // STATE VARIABLES - These CAN change
  String message = "Hello"; // Can be erased and rewritten
  int counter = 0; // Can increase
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(message),
        Text("Count: $counter"),
        ElevatedButton(
          onPressed: () {
            // When button pressed, we CHANGE the state
            setState(() {
              message = "World";
              counter++;
            });
          },
          child: const Text("Change"),
        ),
      ],
    );
  }
}

//next tutorial
class _MyHomePageState extends State<MyHomePage> {
  //  STATE VARIABLES
  String studentName = "Nelisiwe";
  String favoriteSubject = "TPG316C";
  int subjectIndex = 0;
  int studentAge = 20;
  List<String> subjects = ["TPG316C", "SOD316C", "ITS316C", "SOE316C"];
  //  FUNCTION TO INCREASE AGE
  void increaseAge() {
    setState(() {
      studentAge++;
    });
  }

  // BUILD METHOD
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Student Card"),
        backgroundColor: Colors.blue,
      ),
      //body with variables
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //  STUDENT INFO CARD
                // THIS IS THE CODE WE WILL EXTRACT (20+ lines)
                StudentInfoCard(
                  studentName: studentName,
                  studentAge: studentAge,
                  favoriteSubject: favoriteSubject,
                ),
                //END OF CODE TO EXTRACT
                const SizedBox(height: 30),
                // ========== CHANGE SUBJECT BUTTON ==========
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        subjectIndex = (subjectIndex + 1) % subjects.length;
                        favoriteSubject = subjects[subjectIndex];
                      });
                    },
                    child: const Text(
                      "Change Subject",
                      style: TextStyle(fontSize: 18),
                    ),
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

class StudentInfoCard extends StatelessWidget {
  const StudentInfoCard({
    super.key,
    required this.studentName,
    required this.studentAge,
    required this.favoriteSubject,
  });

  final String studentName;
  final int studentAge;
  final String favoriteSubject;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Column(
        children: [
          Text(
            "Student Name: $studentName",
            style: const TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 10),
          Text(
            "Age: $studentAge",
            style: const TextStyle(fontSize: 20, color: Colors.purple),
          ),
          const SizedBox(height: 10),
          Text(
            "Favorite Subject: $favoriteSubject",
            style: const TextStyle(fontSize: 20, color: Colors.green),
          ),
        ],
      ),
    );
  }
}
