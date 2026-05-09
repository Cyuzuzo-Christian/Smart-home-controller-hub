import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartHomeApp());
}

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Home Control Hub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E131D),
        primaryColor: const Color(0xFF00FF9D),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF9D),
          secondary: Color(0xFFFFB700),
          tertiary: Color(0xFFBF5AF2),
          surface: Color(0xFF1B202A),
          onSurface: Color(0xFFDEE2F1),
        ),
        fontFamily: 'Inter',
      ),
      home: const AppStateWrapper(),
    );
  }
}

// --- App State Management ---

enum UserRole { loggedOut, admin, member }

class AppStateWrapper extends StatefulWidget {
  const AppStateWrapper({super.key});

  @override
  State<AppStateWrapper> createState() => _AppStateWrapperState();
}

class _AppStateWrapperState extends State<AppStateWrapper> {
  UserRole _currentRole = UserRole.loggedOut;

  void _login(UserRole role) {
    setState(() => _currentRole = role);
  }

  void _logout() {
    setState(() => _currentRole = UserRole.loggedOut);
  }

  @override
  Widget build(BuildContext context) {
    switch (_currentRole) {
      case UserRole.admin:
        return AdminShell(onLogout: _logout);
      case UserRole.member:
        return MemberShell(onLogout: _logout);
      case UserRole.loggedOut:
        return LoginScreen(onLogin: _login);
    }
  }
}

// --- Common Components ---

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;

  const GlassCard({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: GestureDetector(
        onTap: onTap,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            width: width,
            height: height,
            padding: padding ?? const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color ?? Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class NeonIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final bool isActive;
  final double size;

  const NeonIcon({
    super.key,
    required this.icon,
    required this.color,
    this.isActive = false,
    this.size = 28,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isActive ? color.withValues(alpha: 0.1) : Colors.transparent,
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: Icon(
        icon,
        color: isActive ? color : color.withValues(alpha: 0.4),
        size: size,
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
//                                                                            //
//                                LOGIN PAGE                                  //
//                                                                            //
////////////////////////////////////////////////////////////////////////////////

class LoginScreen extends StatefulWidget {
  final Function(UserRole) onLogin;

  const LoginScreen({super.key, required this.onLogin});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserRole _selectedRole = UserRole.admin;
  bool _obscurePassword = true;
  bool _stayConnected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [Color(0xFF141D2B), Color(0xFF0E131D)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // --- Top Branding ---
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B2433),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00FF9D).withValues(alpha: 0.1),
                          blurRadius: 30,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.hub_outlined,
                      size: 48,
                      color: Color(0xFF00FF9D),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Center(
                  child: Text(
                    'K-NODE',
                    style: TextStyle(
                      fontSize: 52,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -1,
                      color: Color(0xFF00FF9D),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Access your intelligent ecosystem with mission control precision.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white60,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 48),

                // --- Login Card ---
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B2433),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Role Selector Tabs
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0E131D),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            _buildTab(UserRole.admin, 'Home Admin'),
                            _buildTab(UserRole.member, 'Home Member'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Username/Email field
                      _buildLabel('Email or Username', Icons.alternate_email),
                      const SizedBox(height: 8),
                      _buildTextField(
                        hintText: 'user@knode.local',
                        prefixIcon: null,
                      ),
                      const SizedBox(height: 24),

                      // Password field
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildLabel('Secure Password', Icons.lock_outline),
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              'Forgot?',
                              style: TextStyle(
                                color: Color(0xFF00FF9D),
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      _buildTextField(
                        hintText: '••••••••••••••••',
                        obscureText: _obscurePassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.white38,
                            size: 20,
                          ),
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Stay Connected Switch
                      Row(
                        children: [
                          Transform.scale(
                            scale: 0.8,
                            child: Switch(
                              value: _stayConnected,
                              onChanged: (v) =>
                                  setState(() => _stayConnected = v),
                              activeTrackColor: const Color(0xFF00FF9D),
                              activeThumbColor: Colors.white,
                              inactiveTrackColor: Colors.white10,
                            ),
                          ),
                          const Text(
                            'Stay connected for 30 days',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Login Button
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFF00FF9D,
                              ).withValues(alpha: 0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () => widget.onLogin(_selectedRole),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00FF9D),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'LOGIN TO NODE',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 16,
                                  letterSpacing: 1,
                                ),
                              ),
                              SizedBox(width: 12),
                              Icon(Icons.arrow_forward_rounded, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // --- Footer ---
                const SizedBox(height: 48),
                Center(
                  child: RichText(
                    text: const TextSpan(
                      text: "Don't have hardware access? ",
                      style: TextStyle(color: Colors.white60, fontSize: 14),
                      children: [
                        TextSpan(
                          text: 'Request Access',
                          style: TextStyle(
                            color: Color(0xFF00FF9D),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                const Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.fingerprint, size: 18, color: Colors.white24),
                      SizedBox(width: 20),
                      Icon(
                        Icons.qr_code_scanner,
                        size: 18,
                        color: Colors.white24,
                      ),
                      SizedBox(width: 20),
                      Icon(
                        Icons.grid_view_rounded,
                        size: 18,
                        color: Colors.white24,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    '© 2026 K-NODE. All rights reserved.',
                    style: TextStyle(color: Colors.white24, fontSize: 12),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildFooterLink('Privacy'),
                    const SizedBox(width: 20),
                    _buildFooterLink('Terms'),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(UserRole role, String label) {
    bool isSelected = _selectedRole == role;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRole = role),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF1B2433) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? Border.all(
                    color: const Color(0xFF00FF9D).withValues(alpha: 0.2),
                  )
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? const Color(0xFF00FF9D) : Colors.white38,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.white38),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required String hintText,
    bool obscureText = false,
    Widget? suffixIcon,
    Widget? prefixIcon,
  }) {
    return TextField(
      obscureText: obscureText,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white12),
        filled: true,
        fillColor: const Color(0xFF0E131D),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00FF9D), width: 1),
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }

  Widget _buildFooterLink(String text) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white24, fontSize: 12),
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
//                                                                            //
//                                ADMIN SECTION                               //
//                                                                            //
////////////////////////////////////////////////////////////////////////////////

class AdminShell extends StatefulWidget {
  final VoidCallback onLogout;
  const AdminShell({super.key, required this.onLogout});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 0;
  bool _isSystemOn = true;
  final List<ScrollController> _scrollControllers = List.generate(
    4,
    (_) => ScrollController(),
  );

  @override
  void dispose() {
    for (var controller in _scrollControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _toggleSystem(bool value) {
    setState(() {
      _isSystemOn = value;
    });
  }

  void _onItemTapped(int index) {
    if (_scrollControllers[index].hasClients) {
      _scrollControllers[index].jumpTo(0);
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F16),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E131D),
        elevation: 0,
        leading: const Padding(
          padding: EdgeInsets.all(12.0),
          child: Icon(Icons.grid_view_rounded, color: Color(0xFF00FF9D)),
        ),
        title: const Text(
          'K-NODE',
          style: TextStyle(
            color: Color(0xFF00FF9D),
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode_outlined, color: Colors.white70),
            onPressed: () {},
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          AdminDashboard(
            isSystemOn: _isSystemOn,
            onToggle: _toggleSystem,
            scrollController: _scrollControllers[0],
          ),
          AdminDevices(
            isSystemOn: _isSystemOn,
            scrollController: _scrollControllers[1],
          ),
          AdminSchedules(scrollController: _scrollControllers[2]),
          AdminSettings(
            onLogout: widget.onLogout,
            scrollController: _scrollControllers[3],
          ),
        ],
      ),
      floatingActionButton: _selectedIndex == 1
          ? FloatingActionButton(
              onPressed: () {},
              backgroundColor: const Color(0xFF00FF9D),
              elevation: 4,
              child: const Icon(Icons.add, color: Colors.black, size: 30),
            )
          : null,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: const Color(0xFF0E131D),
          selectedItemColor: const Color(0xFF00FF9D),
          unselectedItemColor: Colors.white24,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              activeIcon: Icon(Icons.grid_view_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.devices_other_rounded),
              label: 'Devices',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_outlined),
              label: 'Activity',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

// --- ADMIN DASHBOARD ---

class AdminDashboard extends StatefulWidget {
  final bool isSystemOn;
  final ValueChanged<bool> onToggle;
  final ScrollController? scrollController;
  const AdminDashboard({
    super.key,
    required this.isSystemOn,
    required this.onToggle,
    this.scrollController,
  });

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  bool _turnOnActive = true;
  bool _turnOffActive = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- System Status Card ---
          Container(
            padding: const EdgeInsets.symmetric(vertical: 40),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433),
              borderRadius: BorderRadius.circular(32),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Column(
              children: [
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF00FF9D).withValues(alpha: 0.2),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: GestureDetector(
                      onTap: () => widget.onToggle(!widget.isSystemOn),
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF0E131D),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  (widget.isSystemOn
                                          ? const Color(0xFF00FF9D)
                                          : Colors.redAccent)
                                      .withValues(alpha: 0.2),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.power_settings_new_rounded,
                          size: 60,
                          color: widget.isSystemOn
                              ? const Color(0xFF00FF9D)
                              : Colors.redAccent,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  widget.isSystemOn ? 'SYSTEM ON' : 'SYSTEM OFF',
                  style: TextStyle(
                    color: widget.isSystemOn
                        ? const Color(0xFF00FF9D)
                        : Colors.redAccent,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'AUTO MODE • NIGHT',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Mode and Savings ---
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  'Current Mode',
                  'NIGHT MODE',
                  '18:00 - 23:00 Active',
                  Icons.nightlight_round,
                  const Color(0xFF00FF9D),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildSummaryCard(
                  'Daily Savings',
                  '0.38 kWh',
                  'R₣2.85 Saved today',
                  Icons.energy_savings_leaf_rounded,
                  const Color(0xFFFFB700),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // --- Sensor Overview ---
          _buildAdminSectionHeader('Sensor Overview', showViewAll: true),
          _buildSensorItem(
            'Motion Sensor',
            'Active',
            '1 Detected',
            Icons.sensors_rounded,
            const Color(0xFF00FF9D),
          ),
          _buildSensorItem(
            'Light Sensor',
            '312 lux',
            '1000 lux',
            Icons.light_mode_rounded,
            const Color(0xFFFFB700),
          ),
          _buildSensorItem(
            'Temperature',
            '28.4 °C',
            '50 °C',
            Icons.thermostat_rounded,
            const Color(0xFFBF5AF2),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.sync, size: 14, color: Colors.white24),
                SizedBox(width: 8),
                Text(
                  'Last update: 21:45:32',
                  style: TextStyle(color: Colors.white24, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // --- Today's Activity ---
          _buildAdminSectionHeader('Today\'s Activity', hasDropdown: true),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 150,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildBar(0.2),
                      _buildBar(0.3),
                      _buildBar(0.5),
                      _buildBar(0.4),
                      _buildBar(0.3),
                      _buildBar(0.2),
                      _buildBar(0.3),
                      _buildBar(0.6),
                      _buildBar(0.9),
                      _buildBar(0.7),
                      _buildBar(0.4),
                      _buildBar(0.3),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '00',
                      style: TextStyle(color: Colors.white24, fontSize: 11),
                    ),
                    Text(
                      '06',
                      style: TextStyle(color: Colors.white24, fontSize: 11),
                    ),
                    Text(
                      '12',
                      style: TextStyle(color: Colors.white24, fontSize: 11),
                    ),
                    Text(
                      '18',
                      style: TextStyle(color: Colors.white24, fontSize: 11),
                    ),
                    Text(
                      '24',
                      style: TextStyle(color: Colors.white24, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStat('Total Motions', '152', const Color(0xFF00FF9D)),
                    _buildStat(
                      'Avg ON Time',
                      '12m 48s',
                      const Color(0xFF00FF9D),
                    ),
                    _buildStat('Activations', '23', const Color(0xFF00FF9D)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // --- Schedule ---
          _buildAdminSectionHeader('Schedule'),
          _buildScheduleItem(
            'Turn ON Time',
            '06:00 PM',
            Icons.access_time_filled_rounded,
            widget.isSystemOn ? _turnOnActive : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _turnOnActive = v)
                : null,
          ),
          _buildScheduleItem(
            'Turn OFF Time',
            '11:00 PM',
            Icons.nightlight_round,
            widget.isSystemOn ? _turnOffActive : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _turnOffActive = v)
                : null,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: widget.isSystemOn ? () {} : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0E131D),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 18),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'MANAGE SCHEDULE',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(width: 12),
                Icon(
                  Icons.calendar_today_rounded,
                  size: 16,
                  color: Colors.white38,
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),

          // --- Footer Image ---
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.network(
              'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&q=80&w=1000', // Control room feel
              height: 200,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 40),
          const Center(
            child: Text(
              '© 2026 K-NODE. All rights reserved.',
              style: TextStyle(color: Colors.white24, fontSize: 12),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Privacy',
                  style: TextStyle(color: Colors.white24, fontSize: 12),
                ),
              ),
              const SizedBox(width: 20),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Text(
                  'Terms',
                  style: TextStyle(color: Colors.white24, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white38,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white24, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminSectionHeader(
    String title, {
    bool showViewAll = false,
    bool hasDropdown = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          if (showViewAll)
            const Row(
              children: [
                Text(
                  'View All',
                  style: TextStyle(
                    color: Color(0xFF00FF9D),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(Icons.chevron_right, color: Color(0xFF00FF9D), size: 16),
              ],
            ),
          if (hasDropdown)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1B2433),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Text(
                    'Motions',
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                  SizedBox(width: 8),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.white38,
                    size: 16,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSensorItem(
    String name,
    String status,
    String subValue,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF0E131D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
                Text(
                  status,
                  style: TextStyle(
                    color: color,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                subValue.split(' ')[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subValue.split(' ').sublist(1).join(' '),
                style: const TextStyle(color: Colors.white24, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBar(double heightFactor) {
    return Container(
      width: 12,
      height: 120 * heightFactor,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF00FF9D),
            const Color(0xFF00FF9D).withValues(alpha: 0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white24, fontSize: 10),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildScheduleItem(
    String label,
    String time,
    IconData icon,
    bool isOn,
    void Function(bool)? onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF00FF9D), size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.8,
            child: Switch(
              value: isOn,
              onChanged: onChanged,
              activeTrackColor: const Color(0xFF00FF9D),
              activeThumbColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

// --- ADMIN DEVICES ---

class AdminDevices extends StatefulWidget {
  final bool isSystemOn;
  final ScrollController? scrollController;
  const AdminDevices({
    super.key,
    required this.isSystemOn,
    this.scrollController,
  });

  @override
  State<AdminDevices> createState() => _AdminDevicesState();
}

class _AdminDevicesState extends State<AdminDevices> {
  final Map<String, bool> _deviceStates = {
    'Main Outlet': true,
    'Ceiling Light': false,
    'HVAC Terminal': true,
    'Entry Sensor': false,
    'Humidifier Pro': true,
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Header ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ADMINISTRATOR',
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Manage Devices',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF00FF9D),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00FF9D).withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ElevatedButton.icon(
                  onPressed: widget.isSystemOn ? () {} : null,
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text(
                    'ADD DEVICE',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    foregroundColor: Colors.black,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // --- Living Room Section ---
          _buildRoomHeader('Living Room', 4),
          _buildDeviceCard(
            'Main Outlet',
            'TP-Link Smart Plug',
            '12.4',
            'kWh',
            'CONSUMPTION',
            Icons.power_rounded,
            const Color(0xFF00FF9D),
            widget.isSystemOn ? _deviceStates['Main Outlet']! : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _deviceStates['Main Outlet'] = v)
                : null,
          ),
          _buildDeviceCard(
            'Ceiling Light',
            'Hue Color Gen 4',
            'OFF',
            '',
            'STATUS',
            Icons.lightbulb_outline_rounded,
            const Color(0xFFFFB700),
            widget.isSystemOn ? _deviceStates['Ceiling Light']! : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _deviceStates['Ceiling Light'] = v)
                : null,
          ),
          _buildDeviceCard(
            'HVAC Terminal',
            'Carrier Smart v2',
            '22.5',
            '°C',
            'ACTIVE TARGET',
            Icons.ac_unit_rounded,
            const Color(0xFF00FF9D),
            widget.isSystemOn ? _deviceStates['HVAC Terminal']! : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _deviceStates['HVAC Terminal'] = v)
                : null,
          ),
          const SizedBox(height: 32),

          // --- Master Bedroom Section ---
          _buildRoomHeader('Master Bedroom', 2),
          _buildDeviceCard(
            'Entry Sensor',
            'Zigbee 3.0',
            'STILL',
            '',
            'DETECTED STATE',
            Icons.sensors_rounded,
            const Color(0xFFBF5AF2),
            widget.isSystemOn ? _deviceStates['Entry Sensor']! : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _deviceStates['Entry Sensor'] = v)
                : null,
          ),
          _buildDeviceCard(
            'Humidifier Pro',
            'Dyson AirLink',
            '45',
            '% RH',
            'CURRENT HUMIDITY',
            Icons.opacity_rounded,
            const Color(0xFF00FF9D),
            widget.isSystemOn ? _deviceStates['Humidifier Pro']! : false,
            widget.isSystemOn
                ? (bool v) =>
                      setState(() => _deviceStates['Humidifier Pro'] = v)
                : null,
          ),
          const SizedBox(height: 80), // Space for FAB
        ],
      ),
    );
  }

  Widget _buildRoomHeader(String name, int onlineCount) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        children: [
          Icon(
            name.contains('Living')
                ? Icons.weekend_outlined
                : Icons.bed_outlined,
            color: Colors.white70,
            size: 24,
          ),
          const SizedBox(width: 12),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '$onlineCount ONLINE',
              style: const TextStyle(
                color: Colors.white38,
                fontSize: 9,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: () {},
            child: const Text(
              'EDIT ROOM',
              style: TextStyle(
                color: Color(0xFF00FF9D),
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceCard(
    String title,
    String subtitle,
    String value,
    String unit,
    String label,
    IconData icon,
    Color color,
    bool isOn,
    void Function(bool)? onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E131D),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    if (isOn)
                      BoxShadow(
                        color: color.withValues(alpha: 0.2),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: isOn ? color : Colors.white24,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        value,
                        style: TextStyle(
                          color: isOn ? color : Colors.white70,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (unit.isNotEmpty) ...[
                        const SizedBox(width: 4),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: Text(
                            unit,
                            style: const TextStyle(
                              color: Colors.white38,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white24,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              Transform.scale(
                scale: 0.8,
                child: Switch(
                  value: isOn,
                  onChanged: onChanged,
                  activeTrackColor: const Color(0xFF00FF9D),
                  activeThumbColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- ADMIN ACTIVITY ---

class AdminSchedules extends StatefulWidget {
  final ScrollController? scrollController;
  const AdminSchedules({super.key, this.scrollController});

  @override
  State<AdminSchedules> createState() => _AdminSchedulesState();
}

class _AdminSchedulesState extends State<AdminSchedules> {
  String _selectedTimeFilter = '2D';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Header ---
          const Text(
            'REAL-TIME ANALYTICS',
            style: TextStyle(
              color: Color(0xFF00FF9D),
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Activity Insights',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),

          // --- Time Filter Tabs ---
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B2433),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildTimeTab('2D', _selectedTimeFilter == '2D', () {
                      setState(() => _selectedTimeFilter = '2D');
                    }),
                    _buildTimeTab('7D', _selectedTimeFilter == '7D', () {
                      setState(() => _selectedTimeFilter = '7D');
                    }),
                    _buildTimeTab('30D', _selectedTimeFilter == '30D', () {
                      setState(() => _selectedTimeFilter = '30D');
                    }),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),

          // --- Energy Consumption Card ---
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Energy Consumption',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Power peaks and baseline\nstability across the house.',
                          style: TextStyle(color: Colors.white38, fontSize: 12),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          '4.2',
                          style: TextStyle(
                            color: Color(0xFF00FF9D),
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Text(
                          'kWh',
                          style: TextStyle(
                            color: Color(0xFF00FF9D),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '+ 12% vs avg',
                          style: TextStyle(
                            color: Colors.orange.withValues(alpha: 0.8),
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                // Simple Bar Chart
                SizedBox(
                  height: 180,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildChartBar(0.4, false),
                      _buildChartBar(0.6, false),
                      _buildChartBar(0.9, true),
                      _buildChartBar(0.5, false),
                      _buildChartBar(0.4, false),
                      _buildChartBar(0.3, false),
                      _buildChartBar(0.7, false),
                      _buildChartBar(0.5, false),
                      _buildChartBar(0.8, false),
                      _buildChartBar(0.5, false),
                      _buildChartBar(0.6, false),
                      _buildChartBar(0.7, false),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '00:00',
                      style: TextStyle(color: Colors.white24, fontSize: 10),
                    ),
                    Text(
                      '04:00',
                      style: TextStyle(color: Colors.white24, fontSize: 10),
                    ),
                    Text(
                      '08:00',
                      style: TextStyle(color: Colors.white24, fontSize: 10),
                    ),
                    Text(
                      '12:00',
                      style: TextStyle(color: Colors.white24, fontSize: 10),
                    ),
                    Text(
                      '16:00',
                      style: TextStyle(color: Colors.white24, fontSize: 10),
                    ),
                    Text(
                      '20:00',
                      style: TextStyle(color: Colors.white24, fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Peak Usage Alert ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(24),
              border: const Border(
                left: BorderSide(color: Colors.orange, width: 4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.bolt_rounded, color: Colors.orange, size: 20),
                    SizedBox(width: 12),
                    Text(
                      'Peak Usage Alert',
                      style: TextStyle(
                        color: Colors.orange,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Kitchen appliances spiked 2.1kW at 11:42 AM during high tariff window.',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: BorderSide(
                      color: Colors.orange.withValues(alpha: 0.3),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 24,
                    ),
                  ),
                  child: const Text(
                    'OPTIMIZE LOAD',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- System Health ---
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SYSTEM HEALTH',
                      style: TextStyle(
                        color: Colors.white38,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      '98.4%',
                      style: TextStyle(
                        color: Color(0xFF00FF9D),
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'EFFICIENCY INDEX',
                      style: TextStyle(
                        color: Colors.white24,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 48,
                      height: 48,
                      child: CircularProgressIndicator(
                        value: 0.98,
                        strokeWidth: 3,
                        backgroundColor: Colors.white.withValues(alpha: 0.05),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFF00FF9D),
                        ),
                      ),
                    ),
                    const Icon(Icons.check, color: Color(0xFF00FF9D), size: 20),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // --- System Event Log ---
          const Text(
            'System Event Log',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Audit trail of all user interactions and\nautomated triggers.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B2433),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      icon: Icon(
                        Icons.search_rounded,
                        color: Colors.white24,
                        size: 18,
                      ),
                      hintText: 'Filter events...',
                      hintStyle: TextStyle(color: Colors.white24, fontSize: 13),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B2433),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  color: Colors.white70,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildEventTable(),
          const SizedBox(height: 32),

          // --- Top Consumers ---
          const Text(
            'Top Consumers',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildConsumerItem('HVAC System', 0.8),
          _buildConsumerItem('Water Heater', 0.6),
          _buildConsumerItem('Kitchen Galley', 0.3),
          const SizedBox(height: 32),

          // --- Monthly Statement ---
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433).withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF00FF9D).withValues(alpha: 0.2),
                    ),
                  ),
                  child: const Icon(
                    Icons.file_download_outlined,
                    color: Color(0xFF00FF9D),
                  ),
                ),
                const SizedBox(width: 20),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Monthly Statement Ready',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'September 2023 complete analysis is available for download.',
                        style: TextStyle(color: Colors.white38, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00FF9D),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                  child: const Text(
                    'DOWNLOAD PDF',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildTimeTab(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF0E131D) : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? const Color(0xFF00FF9D) : Colors.white38,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildChartBar(double heightFactor, bool isHighlight) {
    return Container(
      width: 16,
      height: 180 * heightFactor,
      decoration: BoxDecoration(
        color: isHighlight
            ? const Color(0xFF00FF9D)
            : const Color(0xFF00FF9D).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          if (isHighlight)
            BoxShadow(
              color: const Color(0xFF00FF9D).withValues(alpha: 0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
        ],
      ),
    );
  }

  Widget _buildEventTable() {
    return Column(
      children: [
        const Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                'TIMESTAMP',
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'EVENT SOURCE',
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                'ACTION',
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildEventRow(
          '14:02:11',
          'Living Room Hub',
          'HVAC Mode to ECO',
          Icons.hub_outlined,
        ),
        _buildEventRow(
          '13:58:45',
          'Floodlights',
          'Auto-ON 50%',
          Icons.light_mode_rounded,
        ),
        _buildEventRow(
          '13:42:01',
          'Main Entry',
          'Manual Unlock',
          Icons.lock_open_rounded,
        ),
        _buildEventRow(
          '12:15:33',
          'Driveway Cam',
          'Motion Detected',
          Icons.videocam_rounded,
        ),
        const SizedBox(height: 20),
        Center(
          child: TextButton.icon(
            onPressed: () {},
            icon: const Text(
              'VIEW ALL HISTORY',
              style: TextStyle(
                color: Colors.white38,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            label: const Icon(
              Icons.chevron_right,
              color: Colors.white38,
              size: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEventRow(
    String time,
    String source,
    String action,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              time,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Icon(icon, color: const Color(0xFF00FF9D), size: 14),
                const SizedBox(width: 8),
                Text(
                  source,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              action,
              style: const TextStyle(color: Colors.white60, fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConsumerItem(String name, double progress) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              name,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
          Expanded(
            flex: 5,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 12,
                backgroundColor: const Color(0xFF1B2433),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF00FF9D),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- ADMIN SETTINGS ---

class AdminSettings extends StatefulWidget {
  final VoidCallback onLogout;
  final ScrollController? scrollController;
  const AdminSettings({
    super.key,
    required this.onLogout,
    this.scrollController,
  });

  @override
  State<AdminSettings> createState() => _AdminSettingsState();
}

class _AdminSettingsState extends State<AdminSettings> {
  bool _lightLeftOn = true;
  bool _weeklyReports = false;
  bool _anomalyDetection = true;

  String _selectedCurrency = 'RWF';
  String _currencySymbol = 'R₣';
  final TextEditingController _costController = TextEditingController(
    text: '0.12',
  );

  @override
  void dispose() {
    _costController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Header ---
          const Text(
            'Management Terminal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Configure system-wide parameters and access\ncontrols.',
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(height: 32),

          // --- Electricity Card ---
          _buildSectionCard(
            icon: Icons.bolt_rounded,
            iconColor: Colors.orange,
            title: 'Electricity',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'COST PER KWH',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E131D),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.05),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _costController,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),
                      ),
                      Text(
                        _selectedCurrency,
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'CURRENCY UNIT',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildCurrencyTab('R₣', _selectedCurrency == 'RWF', () {
                      setState(() {
                        _selectedCurrency = 'RWF';
                        _currencySymbol = 'R₣';
                      });
                    }),
                    const SizedBox(width: 8),
                    _buildCurrencyTab('\$', _selectedCurrency == 'USD', () {
                      setState(() {
                        _selectedCurrency = 'USD';
                        _currencySymbol = '\$';
                      });
                    }),
                    const SizedBox(width: 8),
                    _buildCurrencyTab('€', _selectedCurrency == 'EUR', () {
                      setState(() {
                        _selectedCurrency = 'EUR';
                        _currencySymbol = '€';
                      });
                    }),
                    const SizedBox(width: 8),
                    _buildCurrencyTab('£', _selectedCurrency == 'GBP', () {
                      setState(() {
                        _selectedCurrency = 'GBP';
                        _currencySymbol = '£';
                      });
                    }),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text(
                          'Electricity settings saved successfully!',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: const Color(0xFF00FF9D),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.all(20),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00FF9D),
                    foregroundColor: Colors.black,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'SAVE SETTINGS',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Alerts Card ---
          _buildSectionCard(
            icon: Icons.notifications_none_rounded,
            iconColor: const Color(0xFF00FF9D),
            title: 'Alerts',
            child: Column(
              children: [
                _buildToggleRow(
                  'Light Left On',
                  'Alert if active > 4 hours',
                  _lightLeftOn,
                  (v) => setState(() => _lightLeftOn = v),
                ),
                _buildToggleRow(
                  'Weekly Reports',
                  'Usage summaries via mail',
                  _weeklyReports,
                  (v) => setState(() => _weeklyReports = v),
                ),
                _buildToggleRow(
                  'Anomaly Detection',
                  'Spikes in power draw',
                  _anomalyDetection,
                  (v) => setState(() => _anomalyDetection = v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Devices Card ---
          _buildSectionCard(
            icon: Icons.router_rounded,
            iconColor: Colors.orange,
            title: 'Devices',
            trailing: _buildSmallAddButton('ADD NEW'),
            child: Column(
              children: [
                _buildDeviceManagementRow(
                  'Main Living Chandelier',
                  'ID: KN-7721',
                ),
                _buildDeviceManagementRow('Master Bedroom AC', 'ID: KN-0841'),
                _buildDeviceManagementRow('Kitchen Smart Plug', 'ID: KN-1120'),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Member Management Card ---
          _buildSectionCard(
            icon: Icons.people_outline_rounded,
            iconColor: const Color(0xFFBF5AF2),
            title: 'Member Management',
            trailing: TextButton.icon(
              onPressed: () {},
              icon: const Icon(
                Icons.person_add_alt_1_rounded,
                size: 16,
                color: Color(0xFF00FF9D),
              ),
              label: const Text(
                'Add\nMember',
                style: TextStyle(color: Color(0xFF00FF9D), fontSize: 11),
              ),
            ),
            child: Column(
              children: [
                const Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        'MEMBER',
                        style: TextStyle(
                          color: Colors.white24,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'ACCESS\nLEVEL',
                        style: TextStyle(
                          color: Colors.white24,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        'ACTION',
                        style: TextStyle(
                          color: Colors.white24,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildMemberRow(
                  'Prince Mugisha',
                  'Princemugisha@knode.local',
                  'OWNER/\nADMIN',
                  Icons.more_vert_rounded,
                ),
                _buildMemberRow(
                  'Seth Crispin',
                  'sethcrispin@knode.local',
                  'MEMBER\nONLY',
                  Icons.more_vert_rounded,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // --- Account Card ---
          _buildSectionCard(
            icon: Icons.account_circle_outlined,
            iconColor: Colors.white70,
            title: 'Account',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E131D),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.vpn_key_outlined,
                        color: Colors.white70,
                        size: 20,
                      ),
                      SizedBox(width: 16),
                      Text(
                        'Change Credentials',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                      Spacer(),
                      Icon(Icons.chevron_right, color: Colors.white24),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'DANGER ZONE',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: BorderSide(
                      color: Colors.orange.withValues(alpha: 0.2),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'FACTORY RESET',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // --- Sign Out ---
          Center(
            child: TextButton.icon(
              onPressed: widget.onLogout,
              icon: const Icon(
                Icons.logout_rounded,
                color: Colors.redAccent,
                size: 20,
              ),
              label: const Text(
                'Sign Out',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // --- Footer ---
          Center(
            child: Column(
              children: [
                Text(
                  '© 2026 K-NODE. All rights reserved.',
                  style: TextStyle(color: Colors.white24, fontSize: 11),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Privacy',
                        style: TextStyle(color: Colors.white24, fontSize: 11),
                      ),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Terms',
                        style: TextStyle(color: Colors.white24, fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    Widget? trailing,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: 24),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              if (trailing != null) trailing,
            ],
          ),
          const SizedBox(height: 24),
          child,
        ],
      ),
    );
  }

  Widget _buildCurrencyTab(String symbol, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF00FF9D).withValues(alpha: 0.1)
                : const Color(0xFF0E131D),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isActive
                  ? const Color(0xFF00FF9D).withValues(alpha: 0.3)
                  : Colors.transparent,
            ),
          ),
          child: Center(
            child: Text(
              symbol,
              style: TextStyle(
                color: isActive ? const Color(0xFF00FF9D) : Colors.white24,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleRow(
    String title,
    String subtitle,
    bool value,
    Function(bool) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: const Color(0xFF00FF9D),
            activeThumbColor: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _buildSmallAddButton(String label) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Adding new device...'),
              backgroundColor: const Color(0xFF00FF9D),
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 1),
            ),
          );
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF00FF9D),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                const Icon(Icons.add, color: Colors.black, size: 14),
                const SizedBox(width: 4),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceManagementRow(String name, String id) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0E131D),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.location_searching_rounded,
            color: Color(0xFF00FF9D),
            size: 18,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  id,
                  style: const TextStyle(color: Colors.white38, fontSize: 10),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Deleting $name ($id)...'),
                  backgroundColor: Colors.redAccent,
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            icon: const Icon(
              Icons.delete_outline_rounded,
              color: Colors.redAccent,
              size: 20,
            ),
            splashRadius: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildMemberRow(
    String name,
    String email,
    String level,
    IconData actionIcon,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.white10,
                  child: Text(
                    name[0],
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        email,
                        style: const TextStyle(
                          color: Colors.white24,
                          fontSize: 10,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF00FF9D).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                level,
                style: const TextStyle(
                  color: Color(0xFF00FF9D),
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Icon(actionIcon, color: Colors.white38, size: 18),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
//                                                                            //
//                               MEMBER SECTION                               //
//                                                                            //
////////////////////////////////////////////////////////////////////////////////

class MemberShell extends StatefulWidget {
  final VoidCallback onLogout;
  const MemberShell({super.key, required this.onLogout});

  @override
  State<MemberShell> createState() => _MemberShellState();
}

class _MemberShellState extends State<MemberShell> {
  int _selectedIndex = 0;
  bool _isSystemOn = true;
  final List<ScrollController> _scrollControllers = List.generate(
    4,
    (_) => ScrollController(),
  );

  @override
  void dispose() {
    for (var controller in _scrollControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _toggleSystem(bool value) {
    setState(() {
      _isSystemOn = value;
    });
  }

  void _onItemTapped(int index) {
    if (_scrollControllers[index].hasClients) {
      _scrollControllers[index].jumpTo(0);
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F16),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0E131D),
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFF00FF9D).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.grid_view_rounded,
            color: Color(0xFF00FF9D),
            size: 18,
          ),
        ),
        title: const Text(
          'K-NODE',
          style: TextStyle(
            color: Color(0xFF00FF9D),
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.dark_mode_outlined, color: Colors.white70),
            onPressed: () {},
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          MemberDashboard(
            isSystemOn: _isSystemOn,
            onToggle: _toggleSystem,
            scrollController: _scrollControllers[0],
          ),
          MemberDevices(
            isSystemOn: _isSystemOn,
            scrollController: _scrollControllers[1],
          ),
          MemberActivity(
            isSystemOn: _isSystemOn,
            onToggle: _toggleSystem,
            scrollController: _scrollControllers[2],
          ),
          MemberSettings(
            onLogout: widget.onLogout,
            scrollController: _scrollControllers[3],
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          backgroundColor: const Color(0xFF0E131D),
          selectedItemColor: const Color(0xFF00FF9D),
          unselectedItemColor: Colors.white24,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.devices_other_rounded),
              label: 'Devices',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.analytics_outlined),
              label: 'Activity',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

// --- MEMBER DASHBOARD ---

class MemberDashboard extends StatefulWidget {
  final bool isSystemOn;
  final ValueChanged<bool> onToggle;
  final ScrollController? scrollController;
  const MemberDashboard({
    super.key,
    required this.isSystemOn,
    required this.onToggle,
    this.scrollController,
  });

  @override
  State<MemberDashboard> createState() => _MemberDashboardState();
}

class _MemberDashboardState extends State<MemberDashboard> {
  bool _privacyMode = false;
  bool _pendantLightOn = true;
  bool _smartPlugOn = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- System Status Card ---
          _buildMemberStatusCard(),
          const SizedBox(height: 32),

          // --- Assigned Devices ---
          _buildMemberHeaderRow(
            'Assigned Devices',
            trailing: _buildPrivacyToggle(),
          ),
          const SizedBox(height: 16),
          _buildMemberDeviceControlCard(
            'Pendant Light',
            'Living Room - Node 04',
            Icons.lightbulb_outline_rounded,
            widget.isSystemOn ? _pendantLightOn : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _pendantLightOn = v)
                : null,
          ),
          const SizedBox(height: 16),
          _buildMemberDeviceControlCard(
            'Smart Plug',
            'Desk Corner - Node 07',
            Icons.power_rounded,
            widget.isSystemOn ? _smartPlugOn : false,
            widget.isSystemOn
                ? (bool v) => setState(() => _smartPlugOn = v)
                : null,
          ),
          const SizedBox(height: 32),

          // --- Shared Ecosystem ---
          _buildMemberHeaderRow('Shared Ecosystem', actionText: 'VIEW ONLY'),
          const SizedBox(height: 16),
          _buildSharedItem(
            'HVAC Unit',
            'Status: Cooling • 22°C',
            Icons.ac_unit_rounded,
          ),
          _buildSharedItem(
            'Main Entrance',
            'Status: Locked',
            Icons.door_front_door_rounded,
          ),
          const SizedBox(height: 32),

          // --- Need More Control? ---
          _buildRequestControlCard(),
          const SizedBox(height: 32),

          // --- Energy Footprint ---
          _buildEnergyFootprintCard(),
          const SizedBox(height: 32),

          // --- Active Schedules ---
          _buildMemberHeaderRow('ACTIVE SCHEDULES'),
          const SizedBox(height: 16),
          _buildScheduleItem(
            'Night Mode Active',
            '22:00 — 06:00',
            Icons.nightlight_round,
          ),
          _buildScheduleItem(
            'Eco-Optimization',
            'ALWAYS ON',
            Icons.bolt_rounded,
          ),
          const SizedBox(height: 48),

          // --- Footer ---
          _buildMemberFooter(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMemberStatusCard() {
    return Column(
      children: [
        GestureDetector(
          onTap: () => widget.onToggle(!widget.isSystemOn),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color:
                        (widget.isSystemOn
                                ? const Color(0xFF00FF9D)
                                : Colors.redAccent)
                            .withValues(alpha: 0.1),
                    width: 2,
                  ),
                ),
              ),
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color:
                        (widget.isSystemOn
                                ? const Color(0xFF00FF9D)
                                : Colors.redAccent)
                            .withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
              ),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color:
                      (widget.isSystemOn
                              ? const Color(0xFF00FF9D)
                              : Colors.redAccent)
                          .withValues(alpha: 0.05),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color:
                          (widget.isSystemOn
                                  ? const Color(0xFF00FF9D)
                                  : Colors.redAccent)
                              .withValues(alpha: 0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.power_settings_new_rounded,
                  color: widget.isSystemOn
                      ? const Color(0xFF00FF9D)
                      : Colors.redAccent,
                  size: 48,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(
          widget.isSystemOn ? 'SYSTEM ON' : 'SYSTEM OFF',
          style: TextStyle(
            color: widget.isSystemOn
                ? const Color(0xFF00FF9D)
                : Colors.redAccent,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Guest Mode • Living Area Access',
          style: TextStyle(color: Colors.white38, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildMemberHeaderRow(
    String title, {
    Widget? trailing,
    String? actionText,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        ?trailing,
        if (actionText != null)
          Text(
            actionText,
            style: const TextStyle(
              color: Colors.white24,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
      ],
    );
  }

  Widget _buildPrivacyToggle() {
    return Row(
      children: [
        const Text(
          'Privacy Mode',
          style: TextStyle(color: Colors.white38, fontSize: 11),
        ),
        const SizedBox(width: 8),
        Transform.scale(
          scale: 0.7,
          child: Switch(
            value: _privacyMode,
            onChanged: widget.isSystemOn
                ? (v) => setState(() => _privacyMode = v)
                : null,
            activeTrackColor: const Color(0xFF00FF9D),
          ),
        ),
      ],
    );
  }

  Widget _buildMemberDeviceControlCard(
    String name,
    String room,
    IconData icon,
    bool isOn,
    void Function(bool)? onToggle,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E131D),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: const Color(0xFF00FF9D), size: 24),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF00FF9D).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'FULL ACCESS',
                  style: TextStyle(
                    color: Color(0xFF00FF9D),
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            room,
            style: const TextStyle(color: Colors.white38, fontSize: 12),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: widget.isSystemOn ? () => onToggle!(true) : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: isOn
                          ? const Color(0xFF00FF9D)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isOn ? const Color(0xFF00FF9D) : Colors.white10,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'ON',
                        style: TextStyle(
                          color: isOn ? Colors.black : Colors.white38,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: widget.isSystemOn ? () => onToggle!(false) : null,
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: !isOn
                          ? const Color(0xFF1B2433)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: !isOn ? Colors.white24 : Colors.white10,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'OFF',
                        style: TextStyle(
                          color: !isOn ? Colors.white : Colors.white10,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSharedItem(String name, String status, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  status,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.lock_outline_rounded,
            color: Colors.white24,
            size: 18,
          ),
        ],
      ),
    );
  }

  Widget _buildRequestControlCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF00FF9D).withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF00FF9D).withValues(alpha: 0.05),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.security_rounded,
              color: Color(0xFF00FF9D),
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Need More Control?',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Request permission from the\nAdministrator to control extra switches\nin common areas.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.5),
          ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF1B2433),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'REQUEST ACCESS',
                style: TextStyle(
                  color: Color(0xFF00FF9D),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnergyFootprintCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.analytics_outlined, color: Colors.white38, size: 16),
              SizedBox(width: 8),
              Text(
                'YOUR DAILY FOOTPRINT',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              const Text(
                '2.4',
                style: TextStyle(
                  color: Color(0xFF00FF9D),
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'kWh',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 0.65,
              backgroundColor: Colors.white.withValues(alpha: 0.05),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF00FF9D),
              ),
              minHeight: 6,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Used 15% less than yesterday',
            style: TextStyle(color: Colors.white38, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(String name, String time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    color: Colors.white38,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberFooter() {
    return Column(
      children: [
        const Text(
          '© 2026 K-NODE. All rights reserved.',
          style: TextStyle(color: Colors.white12, fontSize: 11),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'Privacy',
                style: TextStyle(color: Colors.white24, fontSize: 11),
              ),
            ),
            const Text('•', style: TextStyle(color: Colors.white12)),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Terms',
                style: TextStyle(color: Colors.white24, fontSize: 11),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// --- MEMBER DEVICES ---

class MemberDevices extends StatefulWidget {
  final bool isSystemOn;
  final ScrollController? scrollController;
  const MemberDevices({
    super.key,
    required this.isSystemOn,
    this.scrollController,
  });

  @override
  State<MemberDevices> createState() => _MemberDevicesState();
}

class _MemberDevicesState extends State<MemberDevices> {
  final Map<String, bool> _privacyStates = {
    'Node Gateway X1': true,
    'Atmosphere v4': false,
    'Entry Sentinel': false,
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Header ---
          const Text(
            'My Assigned Devices',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Manage hardware provisioned to you by the administrator.',
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(height: 32),

          // --- Node Gateway X1 ---
          _buildAssignedDeviceCard(
            name: 'Node Gateway X1',
            category: 'Central Hub • Living Room',
            icon: Icons.router_rounded,
            iconColor: const Color(0xFF00FF9D),
            status: 'ACTIVE',
            statusColor: const Color(0xFF00FF9D),
            privacyOn: _privacyStates['Node Gateway X1']!,
            onPrivacyChanged: (v) =>
                setState(() => _privacyStates['Node Gateway X1'] = v),
            bottomLeft: 'ACTIVE NODES',
            bottomRight: '12 Online',
          ),
          const SizedBox(height: 16),

          // --- Atmosphere v4 ---
          _buildAssignedDeviceCard(
            name: 'Atmosphere v4',
            category: 'Climate Control • Bedroom',
            icon: Icons.thermostat_rounded,
            iconColor: Colors.purpleAccent,
            status: 'STANDBY',
            statusColor: Colors.white24,
            privacyOn: _privacyStates['Atmosphere v4']!,
            onPrivacyChanged: (v) =>
                setState(() => _privacyStates['Atmosphere v4'] = v),
            bottomLeft: '22.4°C',
            bottomRight: '45% Humidity',
            isDataStyle: true,
          ),
          const SizedBox(height: 16),

          // --- Entry Sentinel ---
          _buildAssignedDeviceCard(
            name: 'Entry Sentinel',
            category: 'Access Node • Front Door',
            icon: Icons.shield_rounded,
            iconColor: Colors.orangeAccent,
            status: 'SECURED',
            statusColor: const Color(0xFF00FF9D),
            privacyOn: _privacyStates['Entry Sentinel']!,
            onPrivacyChanged: (v) =>
                setState(() => _privacyStates['Entry Sentinel'] = v),
            bottomLeft: 'UPTIME: 99.9%',
            showProgress: true,
          ),
          const SizedBox(height: 32),

          // --- Unassigned Shared Devices ---
          _buildSharedDevicesSection(),
          const SizedBox(height: 32),

          // --- Ecosystem Health Card ---
          _buildEcosystemHealthCard(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildAssignedDeviceCard({
    required String name,
    required String category,
    required IconData icon,
    required Color iconColor,
    required String status,
    required Color statusColor,
    required bool privacyOn,
    required void Function(bool)? onPrivacyChanged,
    required String bottomLeft,
    String? bottomRight,
    bool isDataStyle = false,
    bool showProgress = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 24),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Text(
                        'PRIVACY',
                        style: TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Transform.scale(
                        scale: 0.6,
                        child: Switch(
                          value: widget.isSystemOn ? privacyOn : false,
                          onChanged: widget.isSystemOn
                              ? onPrivacyChanged
                              : null,
                          activeTrackColor: const Color(0xFF00FF9D),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            category,
            style: const TextStyle(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(height: 20),
          if (showProgress) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: const LinearProgressIndicator(
                value: 0.8,
                backgroundColor: Colors.white10,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.orangeAccent),
                minHeight: 4,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                bottomLeft,
                style: TextStyle(
                  color: isDataStyle ? Colors.white : Colors.white24,
                  fontSize: isDataStyle ? 18 : 10,
                  fontWeight: isDataStyle ? FontWeight.bold : FontWeight.w900,
                  letterSpacing: isDataStyle ? 0 : 1,
                ),
              ),
              if (bottomRight != null)
                Text(
                  bottomRight,
                  style: TextStyle(
                    color: isDataStyle ? Colors.white70 : Colors.white70,
                    fontSize: isDataStyle ? 14 : 12,
                    fontWeight: isDataStyle ? FontWeight.w500 : FontWeight.w500,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSharedDevicesSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF00FF9D).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.hub_rounded,
                  color: Color(0xFF00FF9D),
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  'Unassigned Shared Devices',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'These devices are detected in common areas. You may request provisioning from the Site Administrator to gain control.',
            style: TextStyle(color: Colors.white38, fontSize: 12, height: 1.5),
          ),
          const SizedBox(height: 24),
          _buildSharedDeviceRow(
            'Lobby Luminaire Matrix',
            'Common Area • Lighting',
            Icons.lightbulb_outline_rounded,
            'REQUEST',
          ),
          _buildSharedDeviceRow(
            'Ventilation Hub B-1',
            'Basement • HVAC',
            Icons.air_rounded,
            'REQUEST',
          ),
          _buildSharedDeviceRow(
            'Main Gate Controller',
            'Perimeter • Access',
            Icons.directions_car_rounded,
            'PENDING',
            isPending: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSharedDeviceRow(
    String name,
    String location,
    IconData icon,
    String btnText, {
    bool isPending = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF0E131D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white38, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  location,
                  style: const TextStyle(color: Colors.white24, fontSize: 10),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isPending ? Colors.transparent : Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: isPending ? Border.all(color: Colors.white10) : null,
            ),
            child: Row(
              children: [
                if (isPending) ...[
                  const Icon(
                    Icons.access_time_rounded,
                    color: Colors.white24,
                    size: 12,
                  ),
                  const SizedBox(width: 4),
                ],
                Text(
                  btnText,
                  style: TextStyle(
                    color: isPending ? Colors.white24 : Colors.black,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEcosystemHealthCard() {
    return Container(
      height: 160,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&q=80&w=400',
          ),
          fit: BoxFit.cover,
          opacity: 0.2,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.2),
              Colors.black.withValues(alpha: 0.8),
            ],
          ),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Site Ecosystem Healthy',
              style: TextStyle(
                color: Color(0xFF00FF9D),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'All 3 assigned nodes report optimal latency and power efficiency.',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// --- MEMBER ACTIVITY ---

class MemberActivity extends StatefulWidget {
  final bool isSystemOn;
  final ValueChanged<bool> onToggle;
  final ScrollController? scrollController;
  const MemberActivity({
    super.key,
    required this.isSystemOn,
    required this.onToggle,
    this.scrollController,
  });

  @override
  State<MemberActivity> createState() => _MemberActivityState();
}

class _MemberActivityState extends State<MemberActivity> {
  String _activeMode = 'BOOST';

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Energy Footprint Card ---
          _buildMemberEnergyCard(),
          const SizedBox(height: 32),

          // --- Your Devices ---
          _buildMemberSectionHeaderWithAction(
            'Your Devices',
            widget.isSystemOn ? '2 ACTIVE' : '2 INACTIVE',
            widget.isSystemOn ? const Color(0xFF00FF9D) : Colors.redAccent,
          ),
          const SizedBox(height: 16),
          _buildWorkstationSocketCard(),
          const SizedBox(height: 32),

          // --- Recent Activity ---
          _buildMemberRecentActivitySection(),
          const SizedBox(height: 32),

          // --- Network Status ---
          _buildMemberSectionHeaderWithIcon(
            'Network Status',
            Icons.visibility_outlined,
          ),
          const SizedBox(height: 16),
          _buildMemberNetworkStatusCard(),
          const SizedBox(height: 32),

          // --- Mode Switcher ---
          _buildMemberModeSwitcher(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMemberEnergyCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Energy Consumption',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Power peaks and baseline\nstability across the house.',
                    style: TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    '12.4',
                    style: TextStyle(
                      color: Color(0xFF00FF9D),
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    'kWh',
                    style: TextStyle(
                      color: Color(0xFF00FF9D),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '- 5% vs avg',
                    style: TextStyle(
                      color: const Color(0xFF00FF9D).withValues(alpha: 0.8),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 40),
          // Simple Bar Chart
          SizedBox(
            height: 180,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildMemberChartBar(0.4, false),
                _buildMemberChartBar(0.6, false),
                _buildMemberChartBar(0.9, true),
                _buildMemberChartBar(0.5, false),
                _buildMemberChartBar(0.4, false),
                _buildMemberChartBar(0.3, false),
                _buildMemberChartBar(0.7, false),
                _buildMemberChartBar(0.5, false),
                _buildMemberChartBar(0.8, false),
                _buildMemberChartBar(0.5, false),
                _buildMemberChartBar(0.6, false),
                _buildMemberChartBar(0.7, false),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '00:00',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
              Text(
                '04:00',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
              Text(
                '08:00',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
              Text(
                '12:00',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
              Text(
                '16:00',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
              Text(
                '20:00',
                style: TextStyle(color: Colors.white24, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMemberChartBar(double heightFactor, bool isHighlight) {
    return Container(
      width: 16,
      height: 180 * heightFactor,
      decoration: BoxDecoration(
        color: isHighlight
            ? const Color(0xFF00FF9D)
            : const Color(0xFF00FF9D).withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          if (isHighlight)
            BoxShadow(
              color: const Color(0xFF00FF9D).withValues(alpha: 0.3),
              blurRadius: 10,
              spreadRadius: 2,
            ),
        ],
      ),
    );
  }

  Widget _buildMemberSectionHeaderWithAction(
    String title,
    String actionText,
    Color actionColor,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          actionText,
          style: TextStyle(
            color: actionColor,
            fontSize: 11,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildMemberSectionHeaderWithIcon(String title, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Icon(icon, color: Colors.white24, size: 20),
      ],
    );
  }

  Widget _buildWorkstationSocketCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        children: [
          const Text(
            'WORKSTATION SOCKET',
            style: TextStyle(
              color: Colors.white38,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 24),
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color:
                        (widget.isSystemOn
                                ? const Color(0xFF00FF9D)
                                : Colors.redAccent)
                            .withValues(alpha: 0.1),
                    width: 8,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => widget.onToggle(!widget.isSystemOn),
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: widget.isSystemOn
                        ? const Color(0xFF00FF9D)
                        : Colors.redAccent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color:
                            (widget.isSystemOn
                                    ? const Color(0xFF00FF9D)
                                    : Colors.redAccent)
                                .withValues(alpha: 0.4),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.power_settings_new_rounded,
                    color: Colors.black,
                    size: 32,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            widget.isSystemOn ? 'ON' : 'OFF',
            style: TextStyle(
              color: widget.isSystemOn
                  ? const Color(0xFF00FF9D)
                  : Colors.redAccent,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberRecentActivitySection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'RECENT ACTIVITY',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                ),
              ),
              Icon(Icons.history_rounded, color: Colors.white24, size: 16),
            ],
          ),
          const SizedBox(height: 24),
          _buildRecentActivityItem(
            'Auto-off timer engaged',
            'WORKSTATION • 12M AGO',
            Icons.access_time_rounded,
            const Color(0xFF00FF9D),
          ),
          const SizedBox(height: 24),
          _buildRecentActivityItem(
            'Voltage surge detected',
            'SMART PLUG 03 • 2H AGO',
            Icons.warning_amber_rounded,
            Colors.redAccent,
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivityItem(
    String title,
    String subtitle,
    IconData icon,
    Color iconColor,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: iconColor, size: 18),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMemberNetworkStatusCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF0E131D),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              border: Border(
                bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
              ),
            ),
            child: const Row(
              children: [
                Text(
                  'EXTERNAL DEVICES (READ-ONLY)',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          _buildNetworkDeviceRow(
            'Main Refrigerator',
            'CONNECTED',
            const Color(0xFF00FF9D),
            Icons.kitchen_rounded,
          ),
          _buildNetworkDeviceRow(
            'Lobby Lighting',
            'STANDBY',
            Colors.white38,
            Icons.light_rounded,
          ),
          _buildNetworkDeviceRow(
            'Common Area AC',
            'PROTECTED',
            Colors.white38,
            Icons.ac_unit_rounded,
            isLocked: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkDeviceRow(
    String name,
    String status,
    Color statusColor,
    IconData icon, {
    bool isLocked = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white24, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (isLocked)
            const Icon(
              Icons.lock_outline_rounded,
              color: Color(0xFF00FF9D),
              size: 14,
            )
          else
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
              ),
            ),
          const SizedBox(width: 8),
          Text(
            status,
            style: TextStyle(
              color: isLocked ? const Color(0xFF00FF9D) : statusColor,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberModeSwitcher() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF0E131D),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          _buildModeItem(
            'ECO',
            _activeMode == 'ECO',
            () => setState(() => _activeMode = 'ECO'),
          ),
          _buildModeItem(
            'BOOST',
            _activeMode == 'BOOST',
            () => setState(() => _activeMode = 'BOOST'),
          ),
          _buildModeItem(
            'AUTO',
            _activeMode == 'AUTO',
            () => setState(() => _activeMode = 'AUTO'),
          ),
        ],
      ),
    );
  }

  Widget _buildModeItem(String label, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF00FF9D) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isActive ? Colors.black : Colors.white24,
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- MEMBER SETTINGS ---

class MemberSettings extends StatefulWidget {
  final VoidCallback onLogout;
  final ScrollController? scrollController;
  const MemberSettings({
    super.key,
    required this.onLogout,
    this.scrollController,
  });

  @override
  State<MemberSettings> createState() => _MemberSettingsState();
}

class _MemberSettingsState extends State<MemberSettings> {
  bool _deviceStateAlerts = true;
  bool _accessApprovalEmails = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Header ---
          const Text(
            'Member Settings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Manage your personal node environment and access requests.',
            style: TextStyle(color: Colors.white38, fontSize: 13),
          ),
          const SizedBox(height: 32),

          // --- Profile Card ---
          _buildMemberProfileCard(),
          const SizedBox(height: 16),

          // --- Access Management ---
          _buildAccessManagementSection(),
          const SizedBox(height: 16),

          // --- Notification Preferences ---
          _buildNotificationPrefsSection(),
          const SizedBox(height: 16),

          // --- Privacy Mode ---
          _buildPrivacyModeSection(),
          const SizedBox(height: 16),

          // --- Security ---
          _buildSecuritySection(),
          const SizedBox(height: 32),

          // --- Sign Out ---
          Center(
            child: TextButton.icon(
              onPressed: widget.onLogout,
              icon: const Icon(
                Icons.logout_rounded,
                color: Colors.redAccent,
                size: 20,
              ),
              label: const Text(
                'Sign Out',
                style: TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // --- Footer ---
          _buildMemberSettingsFooter(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMemberProfileCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF00FF9D),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Seth Crispin',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'seth.crispin@knode.internal',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.4),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'EDIT',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessManagementSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Access Management',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.key_rounded, color: Colors.white38, size: 20),
            ],
          ),
          const SizedBox(height: 24),
          _buildAccessItem(
            'Kitchen Smart Hub',
            'Request sent 2h ago',
            'PENDING',
            Colors.orangeAccent,
          ),
          const SizedBox(height: 20),
          _buildAccessItem(
            'Master Suite Access',
            'Restricted by Admin',
            'DENIED',
            Colors.redAccent.withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }

  Widget _buildAccessItem(
    String title,
    String subtitle,
    String status,
    Color statusColor,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            status == 'PENDING'
                ? Icons.door_front_door_rounded
                : Icons.shield_rounded,
            color: Colors.white70,
            size: 20,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white38, fontSize: 11),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationPrefsSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Notification Preferences',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildSwitchRow(
            'Device State Alerts',
            Icons.notifications_none_rounded,
            _deviceStateAlerts,
            (v) => setState(() => _deviceStateAlerts = v),
          ),
          const SizedBox(height: 12),
          _buildSwitchRow(
            'Access Approval Emails',
            Icons.mail_outline_rounded,
            _accessApprovalEmails,
            (v) => setState(() => _accessApprovalEmails = v),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchRow(
    String title,
    IconData icon,
    bool value,
    Function(bool) onChanged,
  ) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ),
        Transform.scale(
          scale: 0.8,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: const Color(0xFF00FF9D),
          ),
        ),
      ],
    );
  }

  Widget _buildPrivacyModeSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: const Color(0xFF00FF9D).withValues(alpha: 0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Privacy Mode',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(
                Icons.visibility_off_outlined,
                color: Color(0xFF00FF9D),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'Hide your presence status from all assigned devices.',
            style: TextStyle(color: Colors.white38, fontSize: 12),
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: const Color(0xFF00FF9D),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Text(
                'ACTIVATE STEALTH',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                  letterSpacing: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecuritySection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2433).withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Security',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          _buildSecurityRow('Change Password', Icons.lock_outline_rounded),
          const SizedBox(height: 12),
          _buildSecurityRow('Change appearance', Icons.person_outline_rounded),
        ],
      ),
    );
  }

  Widget _buildSecurityRow(String title, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0E131D),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white38, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: Colors.white24,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildMemberSettingsFooter() {
    return Column(
      children: [
        const Text(
          '© 2026 K-NODE. ALL RIGHTS RESERVED.',
          style: TextStyle(
            color: Colors.white12,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {},
              child: const Text(
                'PRIVACY',
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 16),
            TextButton(
              onPressed: () {},
              child: const Text(
                'TERMS',
                style: TextStyle(
                  color: Colors.white24,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////////////////////////////////
//                                                                            //
//                               HELPERS & UI                                 //
//                                                                            //
////////////////////////////////////////////////////////////////////////////////

// --- Helpers ---

Widget _buildPageWrapper({
  required String title,
  String? subtitle,
  required List<Widget> children,
}) {
  return SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          if (subtitle != null)
            Text(
              title,
              style: const TextStyle(fontSize: 16, color: Colors.white60),
            ),
          Text(
            subtitle ?? title,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 32),
          ...children,
        ],
      ),
    ),
  );
}

Widget _buildSectionHeader(String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16.0),
    child: Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w900,
        color: Colors.white38,
        letterSpacing: 2,
      ),
    ),
  );
}

Widget _buildActivityItem(
  String category,
  String action,
  String time,
  IconData icon,
) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 16.0),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: Colors.white70),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                action,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                '$category • $time',
                style: const TextStyle(fontSize: 11, color: Colors.white38),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _buildSettingsItem(String title, IconData icon, String subtitle) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12.0),
    child: GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: Colors.white38),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
        ],
      ),
    ),
  );
}
