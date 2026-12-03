import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import 'theme/app_theme.dart';
import 'theme/brand_colors.dart';
import '../features/home/presentation/home_screen.dart';
import '../shared/widgets/customer_navigation_bar.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (context, state) => const CustomerShell(),
    ),
  ],
);

class YaqootCustomerApp extends StatelessWidget {
  const YaqootCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'مكتب سفيان للموبايل',
      debugShowCheckedModeBanner: false,
      theme: YaqootTheme.light,
      routerConfig: _router,
      locale: const Locale('ar'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

class CustomerShell extends StatefulWidget {
  const CustomerShell({super.key});

  @override
  State<CustomerShell> createState() => _CustomerShellState();
}

class _CustomerShellState extends State<CustomerShell> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomeScreen(),
    _PlaceholderPage(title: 'المتجر'),
    _PlaceholderPage(title: 'المفضلة'),
    _PlaceholderPage(title: 'السلة'),
    _PlaceholderPage(title: 'حسابي'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: YaqootColors.ivory,
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: CustomerNavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title, style: Theme.of(context).textTheme.headlineSmall),
    );
  }
}
