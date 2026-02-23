import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white, size: 28),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          "FORMULA ONE",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          PopupMenuButton<int>(
            icon: const CircleAvatar(
              backgroundColor: Color(0xFFFF0000),
              child: Icon(Icons.person, color: Colors.white),
            ),
            offset: const Offset(0, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            color: const Color(0xFF616161),
            itemBuilder: (context) => [
              const PopupMenuItem(
                enabled: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "john",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "john@gmail.com",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(),
              PopupMenuItem(
                value: 1,
                child: ListTile(
                  leading: Icon(Icons.settings, color: Colors.white),
                  title: Text("Settings", style: TextStyle(color: Colors.white)),
                ),
              ),
              PopupMenuItem(
                value: 2,
                child: ListTile(
                  leading: Icon(Icons.logout, color: Colors.redAccent),
                  title: Text("Logout", style: TextStyle(color: Colors.redAccent)),
                ),
              ),
            ],
            onSelected: (value) {
              if (value == 2) {
                Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),

      drawer: Drawer(
        backgroundColor: const Color(0xFF111111),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              padding: EdgeInsets.zero,
              margin: EdgeInsets.zero,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'assets/images/bgdash.jpg',
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.15),
                          Colors.black.withOpacity(0.65),
                          Colors.black.withOpacity(0.90),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "F-ONE Menu",
                          style: TextStyle(
                            color: Color(0xFFE10600),
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            shadows: [Shadow(blurRadius: 6, color: Colors.black87, offset: Offset(1, 2))],
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Welcome, john",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            shadows: [Shadow(blurRadius: 4, color: Colors.black, offset: Offset(1, 1))],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Dashboard
            ListTile(
              leading: const Icon(Icons.dashboard, color: Colors.white),
              title: const Text("Dashboard", style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),

            // Race Schedule
            ListTile(
              leading: const Icon(Icons.calendar_today, color: Colors.white),
              title: const Text("Race Schedule", style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pop(context),
            ),

            // Teams
            ListTile(
              leading: const Icon(Icons.group_work, color: Colors.white),
              title: const Text("Teams", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Teams screen
              },
            ),

            // Drivers
            ListTile(
              leading: const Icon(Icons.sports_motorsports, color: Colors.white),
              title: const Text("Drivers", style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Drivers screen
              },
            ),

            // Winner Prediction (new item)
            ListTile(
              leading: const Icon(Icons.emoji_events_outlined, color: Colors.amber),
              title: const Text(
                "Winner Prediction",
                style: TextStyle(color: Colors.amber, fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                "Predict race winners",
                style: TextStyle(color: Colors.amberAccent, fontSize: 12),
              ),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Winner Prediction screen
                // Navigator.pushNamed(context, '/winner-prediction');
              },
            ),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "© 2026 Formula 1",
                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Scrollbar(
          thumbVisibility: true,
          thickness: 7,
          radius: const Radius.circular(12),
          interactive: true,
          trackVisibility: true,
          scrollbarOrientation: ScrollbarOrientation.right,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                // Header
                Stack(
                  children: [
                    Container(
                      height: 260,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/bdnews.jpg'),
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      ),
                    ),
                    Container(
                      height: 260,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.1),
                            Colors.black.withOpacity(0.5),
                            Colors.black.withOpacity(0.85),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "F1 News Hub",
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                                shadows: [Shadow(blurRadius: 8, color: Colors.black87)],
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Latest Updates from the 2026 Season",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white70,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: Column(
                    children: [
                      _buildInfoCard(
                        title: "Next Race",
                        subtitle: "Australia GP",
                        detail: "March 23-25, 2026",
                        icon: Icons.calendar_today,
                        color: Colors.red,
                      ),
                      const SizedBox(height: 16),

                      _buildInfoCard(
                        title: "Championship Leader",
                        subtitle: "Max Verstappen",
                        detail: "69 Points",
                        icon: Icons.trending_up,
                        color: Colors.blue,
                        trailing: const Icon(Icons.arrow_upward, color: Colors.green),
                      ),
                      const SizedBox(height: 16),

                      _buildInfoCard(
                        title: "Leading Constructor",
                        subtitle: "Red Bull Racing",
                        detail: "123 Points",
                        icon: Icons.emoji_events,
                        color: Colors.green,
                        trailing: const Icon(Icons.group, color: Colors.white),
                      ),
                      const SizedBox(height: 32),

                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/bahrain.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [Colors.black.withOpacity(0.85), Colors.transparent],
                            ),
                          ),
                          padding: const EdgeInsets.all(20),
                          alignment: Alignment.bottomLeft,
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Dominates Bahrain GP",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  shadows: [Shadow(blurRadius: 4, color: Colors.black87)],
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Three-Time Winner!",
                                style: TextStyle(fontSize: 16, color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),

                      // Add your news cards / feed here if you have them
                    ],
                  ),
                ),

                const SizedBox(height: 120),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String subtitle,
    required String detail,
    required IconData icon,
    required Color color,
    Widget? trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E).withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.4), width: 1.5),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(detail, style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}