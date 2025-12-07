import 'package:flutter/material.dart';
import 'package:flutter_application_1/profile_page.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: Icon(Icons.home),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.greenAccent,
        title: Text("My Flutter Project"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.person)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: "Add",
        elevation: 50,
        child: Icon(Icons.add),
      ),
      drawer: NavigationDrawer(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
          ),
          ListTile(
            onTap: () {

            },
            leading: Icon(Icons.home),
            title: Text("HomePage"),
          ),
          Divider(),
          ListTile(
            onTap: () {
               Navigator.push(
                context,
                MaterialPageRoute(builder: (context) {
                  return ProfilePage();
                },)
              );
            },
            leading: Icon(Icons.person),
            title: Text("ProfilePage"),
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            height: 500,
            width: 350,
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.brown, Colors.brown.shade200],
              ),
              border: Border.all(color: Colors.red, width: 5),
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Column(
              
              children: [
                Text(
                  "Welcome to homepage",
                  style: google_fonts.lobster(textStyle: TextStyle(fontSize: 30)),
                ),
                Image.asset('assets/images/images.jpeg', height: 200),
        
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          
                        ),
                        child: Text("Elevated"),
                      ),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          
                        ),
                        child: Text("Texted"),
                      ),
                      OutlinedButton(onPressed: () {}, child: Text("Outlined")),
                    ],
                  ),
                ),
                
                Container(height: 100, width: 100, color: Colors.blueGrey),
              
              ],
            ),
          ),
        ),
      ),
    );
  }
}