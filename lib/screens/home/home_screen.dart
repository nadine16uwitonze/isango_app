import 'package:flutter/material.dart';
import 'package:isango_app/core/constants/app_routes.dart';
import 'package:isango_app/core/services/auth_service.dart';
import 'package:isango_app/screens/shared/placeholder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!AuthService.instance.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      });
      return const SizedBox.shrink();
    }

    return const IsangoPlaceholderScreen(
      title: "Isango Home",
      message: "This will be implemented in our next recording",
      currentIndex: 0,
      showBottomNavigation: true,
    );
  }
}
