import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HealthAppScreen(),
    );
  }
}

class HealthAppScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Column(
          children: [
            _buildProfileHeader(),
            SizedBox(height: 10),
            _buildOvalTabBar(),
            Expanded(
              child: TabBarView(
                children: [
                  _buildJournalTab(),
                  _buildUpdateTab(),
                  _buildActivityTab(),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: _buildCustomBottomNavigationBar(),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        floatingActionButton: _buildMiddleFloatingButton(),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
      color: Colors.blue[50],
      child: Row(
        children: [
          Column(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: NetworkImage(
                      'https://via.placeholder.com/150/0000FF/FFFFFF?text=Profile',
                    ),
                  ),

                  Container(
                    margin: EdgeInsets.only(top: 20),
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: Colors.grey.withOpacity(0.5)),
                      ],
                      border: Border.all(color: Colors.blue[100]!, width: 1),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          size: 10,
                          color: Colors.yellow[700],
                        ),
                        SizedBox(width: 2),
                        Text(
                          '0',
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Andrea Suryatanaya',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.share, size: 20),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.edit, size: 20),
                      onPressed: () {},
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Text(' Level 1 •', style: TextStyle(fontSize: 14)),
                    Text(
                      ' 0',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('🌙 Awakening', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOvalTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.6))],
        ),
        child: ClipRRect(
          child: TabBar(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            labelColor: Colors.teal,
            indicator: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(5),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            tabs: const [
              Tab(text: 'Journal'),
              Tab(text: 'Update'),
              Tab(text: 'Activity'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJournalTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildTodayActivitySection(),
          _buildFatLossSection(),
          _buildProgressSection(),
        ],
      ),
    );
  }

  Widget _buildUpdateTab() {
    return Center(child: Text('Update Tab Content'));
  }

  Widget _buildActivityTab() {
    return Center(child: Text('Activity Tab Content'));
  }

  Widget _buildTodayActivitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Container(
          margin: EdgeInsets.only(top: 20, left: 10),
          child: Row(
            children: [
              Icon(Icons.alarm),
              Text(
                ' Today Activity',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),

        Card(
          margin: EdgeInsets.all(16.0),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Overview Program',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Keep your streak and make every move matter!',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildActivityItem(
                      Icons.local_fire_department,
                      Colors.red,
                      'CALORIE',
                      '2356',
                      '1876 kcals',
                    ),
                    _buildActivityItem(
                      Icons.opacity,
                      Colors.blue,
                      'DRINK',
                      '3',
                      '8 glasses',
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildActivityItem(
                      Icons.directions_walk,
                      Colors.green,
                      'ACTIVITY',
                      '4578',
                      '5000 steps',
                    ),
                    _buildActivityItem(
                      Icons.bedtime,
                      Colors.purple,
                      'SLEEPS',
                      '4',
                      '8 hours',
                    ),
                  ],
                ),
                SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text('Start'),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                      foregroundColor: Colors.black,
                      backgroundColor: Colors.teal,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Please update health progress every week to keep track of your goals.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem(
    IconData icon,
    Color color,
    String title,
    String value,
    String subtitle,
  ) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            Column(
              children: [
                Text(
                  value,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFatLossSection() {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 20, left: 10),
          child: Row(
            children: [
              Icon(Icons.balance),
              Text(
                ' Log Weight',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Card(
          margin: EdgeInsets.all(16.0),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Fat Loss',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Track your most up-to-date weight here',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text('Weight', style: TextStyle(fontSize: 16)),
                        Text(
                          ' 54.04 ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        Text('kg', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('Loss', style: TextStyle(fontSize: 16)),
                        Text(
                          ' -0.0 ',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                        Text('kg', style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: 100,

                      barTouchData: BarTouchData(enabled: false),
                      titlesData: FlTitlesData(
                        show: true,
                        topTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                'Day ${value.toInt()}',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              );
                            },
                            reservedSize: 25,
                          ),
                        ),
                        leftTitles: AxisTitles(
                          axisNameWidget: RotatedBox(
                            quarterTurns: 12,
                            child: Text(
                              'PERCENTAGE (%)',

                            ),
                          ),
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (value, meta) {
                              return Text(
                                '${value.toInt()}',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              );
                            },
                            reservedSize: 30,
                          ),
                        ),
                      ),
                      borderData: FlBorderData(
                          show: true,
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.grey,
                            width: 2
                          ),
                          left: BorderSide(
                            color: Colors.transparent,
                            width: 0,
                          ),
                        )
                      ),
                      gridData: FlGridData(show: false),
                      barGroups: [
                        // Day 1
                        BarChartGroupData(
                          x: 1,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 3,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 3,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 11,
                            ),
                            BarChartRodData(
                              toY: 11,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 32,
                            ),
                            BarChartRodData(
                              toY: 32,
                              color: Colors.green,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 36,
                            ),
                            BarChartRodData(
                              toY: 36,
                              color: Colors.deepPurple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 40,
                            ),
                          ],
                        ),

                        // Day 2
                        BarChartGroupData(
                          x: 2,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 28,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 28,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 35,
                            ),
                            BarChartRodData(
                              toY: 35,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 38,
                            ),
                            BarChartRodData(
                              toY: 38,
                              color: Colors.green,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 61,
                            ),
                            BarChartRodData(
                              toY: 61,
                              color: Colors.purple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 65,
                            ),
                          ],
                        ),

                        // Day 3
                        BarChartGroupData(
                          x: 3,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 33,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 33,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 36,
                            ),
                            BarChartRodData(
                              toY: 36,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 42,
                            ),
                            BarChartRodData(
                              toY: 42,
                              color: Colors.green,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 61,
                            ),
                            BarChartRodData(
                              toY: 61,
                              color: Colors.deepPurple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 88,
                            ),
                          ],
                        ),

                        // Day 4
                        BarChartGroupData(
                          x: 4,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 6,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 6,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 9,
                            ),
                            BarChartRodData(
                              toY: 9,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 12,
                            ),
                            BarChartRodData(
                              toY: 12,
                              color: Colors.green,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 15,
                            ),
                            BarChartRodData(
                              toY: 15,
                              color: Colors.deepPurple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 18,
                            ),
                          ],
                        ),

                        // Day 5
                        BarChartGroupData(
                          x: 5,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 18,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 18,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 50,
                            ),
                            BarChartRodData(
                              toY: 50,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 57,
                            ),
                            BarChartRodData(
                              toY: 57,
                              color: Colors.green,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 66,
                            ),
                            BarChartRodData(
                              toY: 66,
                              color: Colors.deepPurple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 70,
                            ),
                          ],
                        ),

                        // Day 6
                        BarChartGroupData(
                          x: 6,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 10,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 10,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 15,
                            ),
                            BarChartRodData(
                              toY: 15,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 22,
                            ),
                            BarChartRodData(
                              toY: 22,
                              color: Colors.green,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 40,
                            ),
                            BarChartRodData(
                              toY: 40,
                              color: Colors.deepPurple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 58,
                            ),
                          ],
                        ),

                        // Day 7
                        BarChartGroupData(
                          x: 7,
                          groupVertically: true,
                          barRods: [
                            BarChartRodData(
                              toY: 5,
                              color: Colors.yellow,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                            ),
                            BarChartRodData(
                              toY: 5,
                              color: Colors.blueAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 20,
                            ),
                            BarChartRodData(
                              toY: 18,
                              color: Colors.pinkAccent,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 62,
                            ),
                            BarChartRodData(
                              toY: 62,
                              color: Colors.lightGreen,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 75,
                            ),
                            BarChartRodData(
                              toY: 75,
                              color: Colors.deepPurple,
                              width: 30,
                              borderRadius: BorderRadius.zero,
                              fromY: 80,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    'DAY PER WEEK',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildLegendItem(Colors.blue, 'Calorie'),
                    _buildLegendItem(Colors.green, 'Protein'),
                    _buildLegendItem(Colors.amber, 'Carbohydrate'),
                    _buildLegendItem(Colors.purple, 'Fat'),
                    _buildLegendItem(Colors.pink, 'Fiber'),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.info_outline_rounded, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Please update health progress every week to keep track of your goals.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      children: [
        Container(width: 12, height: 12, color: color),
        SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget _buildProgressSection() {
    return Column(
      children: [
        Container(
          margin: EdgeInsets.only(top: 20, left: 10),
          child: Row(
            children: [
              Icon(Icons.trending_up, color: Colors.red),
              Text(
                ' Let\'s Recheck Your Progress',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        Card(
          margin: EdgeInsets.all(16.0),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ready to Know Your Body Better?',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text(
                  'Monitor your body\'s balance each week',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 16),
                Text('Last Updated', style: TextStyle(fontSize: 14)),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text('Update Here'),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(8),
                      ),
                      foregroundColor: Colors.white70,
                      backgroundColor: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline_rounded, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Please update health progress every week to keep track of your goals.',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMiddleFloatingButton() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.pink,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: FloatingActionButton(
        backgroundColor: Colors.transparent,
        elevation: 0,
        onPressed: () {},
        child: Icon(Icons.favorite, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildCustomBottomNavigationBar() {
    return BottomAppBar(
      shape: CircularNotchedRectangle(),
      notchMargin: 6.0,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: Icon(Icons.home, size: 24), onPressed: () {}),
                Text('Home', style: TextStyle(fontSize: 10)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.people, size: 24),
                  onPressed: () {},
                ),
                Text('Social', style: TextStyle(fontSize: 10)),
              ],
            ),
            SizedBox(width: 40), // Space for the middle floating button
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.videogame_asset_rounded, size: 24),
                  onPressed: () {},
                ),
                Text('Game', style: TextStyle(fontSize: 10)),
              ],
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.card_giftcard, size: 24),
                  onPressed: () {},
                ),
                Text('Reward', style: TextStyle(fontSize: 10)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
