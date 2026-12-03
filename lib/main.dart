import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'features/auth/login_screen.dart';
import 'features/chat/incoming_call_dialog.dart';
import 'features/contacts/contacts_screen.dart';
import 'features/feed/feed_screen.dart';
import 'features/friends/friends_screen.dart';
import 'features/profile/profile_screen.dart';
import 'services/auth_service.dart';
import 'services/call_service.dart';
import 'services/notification_service.dart';

/// Chế độ giao diện mặc định MÀU ĐEN (ThemeMode.dark)
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier<ThemeMode>(ThemeMode.dark);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MiniSocialApp());
}

class MiniSocialApp extends StatelessWidget {
  const MiniSocialApp({super.key});

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF6366F1); // Indigo Accent
    final secondaryColor = const Color(0xFFEC4899); // Pink Accent
    final borderSide = const BorderSide(color: Color(0xFF475569), width: 1.5);

    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, _) {
        return MaterialApp(
          key: ValueKey(currentMode), // RESET SẠCH INK RENDERER KHI CHUYỂN CHẾ ĐỘ
          title: 'MiniSocial',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,

          // 1. GIAO DIỆN SÁNG CHUẨN NATIVE
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            colorScheme: ColorScheme.fromSeed(
              seedColor: primaryColor,
              primary: primaryColor,
              secondary: secondaryColor,
              brightness: Brightness.light,
            ),
            scaffoldBackgroundColor: const Color(0xFFF8FAFC),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(fontSize: 16, height: 1.35, letterSpacing: 0.15),
              bodyMedium: TextStyle(fontSize: 14, height: 1.3, letterSpacing: 0.1),
              bodySmall: TextStyle(fontSize: 12, height: 1.25, letterSpacing: 0.1),
              titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.3),
              titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, height: 1.3),
              titleSmall: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, height: 1.25),
              labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, height: 1.25),
              labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.25),
              labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, height: 1.2),
            ),
            appBarTheme: const AppBarTheme(
              centerTitle: false,
              elevation: 0,
              backgroundColor: Colors.white,
              foregroundColor: Colors.black87,
              titleTextStyle: TextStyle(
                color: Colors.black87,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
          ),

          // 2. GIAO DIỆN TỐI CHUẨN ĐẸP MẮT (Dark Theme Cân Bằng Cỡ Chữ)
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            colorScheme: ColorScheme.fromSeed(
              seedColor: primaryColor,
              primary: primaryColor,
              secondary: secondaryColor,
              brightness: Brightness.dark,
              surface: const Color(0xFF1E293B),
            ),

            scaffoldBackgroundColor: const Color(0xFF0F172A),
            textTheme: const TextTheme(
              bodyLarge: TextStyle(fontSize: 16, height: 1.35, letterSpacing: 0.15),
              bodyMedium: TextStyle(fontSize: 14, height: 1.3, letterSpacing: 0.1),
              bodySmall: TextStyle(fontSize: 12, height: 1.25, letterSpacing: 0.1),
              titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.3),
              titleMedium: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, height: 1.3),
              titleSmall: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, height: 1.25),
              labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, height: 1.25),
              labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.25),
              labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, height: 1.2),
            ),
            appBarTheme: const AppBarTheme(
              centerTitle: false,
              elevation: 0,
              backgroundColor: Color(0xFF0F172A),
              foregroundColor: Colors.white,
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
            cardTheme: CardThemeData(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: Color(0xFF334155), width: 1.5),
              ),
              color: const Color(0xFF1E293B),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: const Color(0xFF1E293B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF334155), width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: primaryColor, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
            outlinedButtonTheme: OutlinedButtonThemeData(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                side: borderSide,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, height: 1.25),
              ),
            ),
            filledButtonTheme: FilledButtonThemeData(
              style: FilledButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
                textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, height: 1.25),
              ),
            ),
            navigationBarTheme: NavigationBarThemeData(
              backgroundColor: const Color(0xFF1E293B),
              indicatorColor: primaryColor.withValues(alpha: 0.25),
              elevation: 8,
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              height: 72,
              labelTextStyle: WidgetStateProperty.all(
                const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, height: 1.2),
              ),
            ),
          ),
          home: const AuthGate(),
        );
      },
    );
  }
}

/// Cổng kiểm tra trạng thái đăng nhập tự động
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasData && snapshot.data != null) {
          return const MainNavigationScreen();
        }
        return const LoginScreen();
      },
    );
  }
}

/// Màn hình khung chứa Bottom Navigation Bar hiện đại & Lắng nghe Thông báo
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  StreamSubscription<List<CallModel>>? _incomingCallSub;
  String? _currentlyShowingCallId;

  final List<Widget> _screens = const [
    KeyedSubtree(key: ValueKey('feed_tab'), child: FeedScreen()),
    KeyedSubtree(key: ValueKey('chat_tab'), child: FriendsScreen()),
    KeyedSubtree(key: ValueKey('contacts_tab'), child: ContactsScreen()),
    KeyedSubtree(key: ValueKey('profile_tab'), child: ProfileScreen()),
  ];

  @override
  void initState() {
    super.initState();
    _initNotifications();
  }

  Future<void> _initNotifications() async {
    final currentUid = AuthService().currentUser?.uid;
    if (currentUid != null) {
      final notifService = NotificationService();
      await notifService.initializeLocalNotifications();
      notifService.listenToRealtimeNotifications(currentUid);

      // Lắng nghe cuộc gọi đến thời gian thực từ Firestore
      _incomingCallSub?.cancel();
      _incomingCallSub = CallService().listenToIncomingCalls(currentUid).listen((calls) {
        if (!mounted || calls.isEmpty) return;
        final incomingCall = calls.first;
        if (_currentlyShowingCallId != incomingCall.callId) {
          _currentlyShowingCallId = incomingCall.callId;

          // Phát thông báo đẩy cuộc gọi đến tức thời trên thanh trạng thái
          final callTypeStr = incomingCall.isVideoCall ? '🎥 Cuộc gọi video đến' : '📞 Cuộc gọi thoại đến';
          NotificationService().showLocalNotification(
            id: incomingCall.callId.hashCode,
            title: '$callTypeStr từ ${incomingCall.callerName}',
            body: 'Chạm để trả lời cuộc gọi ngay!',
          );

          _showIncomingCallDialog(incomingCall);
        }
      });
    }
  }

  void _showIncomingCallDialog(CallModel call) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => IncomingCallDialog(call: call),
    ).then((_) {
      _currentlyShowingCallId = null;
    });
  }

  @override
  void dispose() {
    _incomingCallSub?.cancel();
    NotificationService().stopListening();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() => _selectedIndex = index);
          },
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded, color: primary),
              label: 'Trang chủ',
            ),
            NavigationDestination(
              icon: const Icon(Icons.chat_bubble_outline_rounded),
              selectedIcon: Icon(Icons.chat_bubble_rounded, color: primary),
              label: 'Chat',
            ),
            NavigationDestination(
              icon: const Icon(Icons.contacts_outlined),
              selectedIcon: Icon(Icons.contacts_rounded, color: primary),
              label: 'Danh bạ',
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded, color: primary),
              label: 'Trang cá nhân',
            ),
          ],
        ),
      ),
    );
  }
}
