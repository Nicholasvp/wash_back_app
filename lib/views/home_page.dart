import 'package:flutter/material.dart';
import 'package:wash_back_app/controllers/home_controller.dart';
import 'package:wash_back_app/views/customers_page.dart';
import 'package:wash_back_app/views/dashboard_page.dart';
import 'package:wash_back_app/views/services_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = HomeController();
    return Scaffold(
      body: ValueListenableBuilder<int>(
        valueListenable: homeController.currentIndex,
        builder: (context, currentIndex, child) {
          return IndexedStack(
            index: currentIndex,
            children: const [DashboardPage(), CustomersPage(), ServicesPage()],
          );
        },
      ),
      bottomNavigationBar: ValueListenableBuilder(
        valueListenable: homeController.currentIndex,
        builder: (context, index, child) {
          return NavigationBar(
            destinations: const [
              NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
              NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
              NavigationDestination(
                icon: Icon(Icons.reorder_rounded),
                label: 'Orders',
              ),
            ],
            selectedIndex: index,
            onDestinationSelected: (int index) {
              homeController.currentIndex.value = index;
            },
          );
        },
      ),
    );
  }
}
