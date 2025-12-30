import 'package:flutter/material.dart';
import 'package:travle_app_ui/services/support_widget.dart';

enum Continent { asia, europe, africa }

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Continent _selectedContinent;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _selectedContinent = Continent.asia;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 218, 252, 208),
      body: Container(
        margin: EdgeInsets.only(top: 50, left: 20, right: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  child: Column(
                    children: [
                      Text(
                        'Hello Vanessa',
                        style: AppWidget.headlineText(22.0),
                      ),
                      Text(
                        'Welcome to TripGuide',
                        style: TextStyle(fontFamily: 'Poppins'),
                      ),
                    ],
                  ),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: Image.asset(
                    "assets/images/girl.jpg",
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 60,
                    padding: EdgeInsets.only(left: 20),
                    alignment: Alignment.center,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Center(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search Location',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.black12,
                    borderRadius: BorderRadius.circular(60),
                  ),
                  child: Image.asset(
                    'assets/images/filter.png',
                    height: 30,
                    width: 30,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text('Select Your Next Trip', style: AppWidget.headlineText(20)),
            SizedBox(height: 20),

            Container(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  AppWidget.countryClip(
                    'Asia',
                    isSelect: _selectedContinent == Continent.asia,
                    onTap: () => setState(() {
                      _selectedContinent = Continent.asia;
                    }),
                  ),
                  SizedBox(width: 20),
                  AppWidget.countryClip(
                    'Europe',
                    isSelect: _selectedContinent == Continent.europe,
                    onTap: () => setState(() {
                      _selectedContinent = Continent.europe;
                    }),
                  ),
                  SizedBox(width: 20),
                  AppWidget.countryClip(
                    'Africa',
                    isSelect: _selectedContinent == Continent.africa,
                    onTap: () => setState(() {
                      _selectedContinent = Continent.africa;
                    }),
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
