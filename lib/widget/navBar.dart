import 'package:flutter/material.dart';
import '../screens/HomeScreen.dart';
import '../screens/ExploreScreen.dart';
import '../screens/AddScreen.dart';
import '../screens/ProfileScreen.dart';
import '../screens/FavScreen.dart';
import '../screens/notifications.dart';

class CustomBottomNav extends StatefulWidget {
  const CustomBottomNav({super.key});

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<Widget> pages = const [
    HomeScreen(),
    ExploreMap(),
    AddScreen(),
    FavScreen(),
    ProfileScreen(),
  ];

  final List<IconData> icons = [
    Icons.home,
    Icons.search,
    Icons.add_box_outlined,
    Icons.favorite_border,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),

            ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context);
              },
            ),

            ListTile(
              leading: Icon(Icons.person),
              title: Text('Settings'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          _currentIndex == 1 ? 120 : 60, 
        ),

        child: AppBar(
          backgroundColor: Colors.blue,

          leading: Builder(
            builder: (BuildContext context) {
              return IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            },
          ),

          title: const Text(
            "Smart Heritage System",
            style: TextStyle(color: Colors.white),
          ),

          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Notifications(),
                  ),
                );
              },
              icon: const Icon(Icons.notifications_none_rounded),
              color: Colors.white,
            ),
            const SizedBox(width: 10),
          ],

          bottom: _currentIndex == 1
              ? PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      controller: _searchController,

                      decoration: InputDecoration(
                        hintText: "Search places...",
                        filled: true,
                        fillColor: Colors.black87,
                        prefixIcon: const Icon(Icons.search),

                        suffixIcon: IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                          },
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                      ),

                      onChanged: (value) {
                        print("Search: $value");
                      },
                    ),
                  ),
                )
              : null,
        ),
      ),

      body: pages[_currentIndex],

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.black,
          boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(icons.length, (index) {
            final isSelected = _currentIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = index;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.symmetric(
                  horizontal: isSelected ? 16 : 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.blue.withValues(alpha: 0.30)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Icon(
                  icons[index],
                  size: isSelected ? 28 : 28,
                  color: isSelected ? Colors.blue : Colors.grey,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
