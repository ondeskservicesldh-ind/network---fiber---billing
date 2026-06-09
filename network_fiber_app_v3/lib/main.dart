
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const NetworkApp());
}

class NetworkApp extends StatelessWidget {
  const NetworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Network Fiber Billing',
      theme: ThemeData.dark(),
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Customer {
  final String name;
  final String phone;
  final String plan;
  final int monthlyAmount;
  bool billGenerated;

  Customer({
    required this.name,
    required this.phone,
    required this.plan,
    required this.monthlyAmount,
    this.billGenerated = false,
  });
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Customer> customers = [
    Customer(
      name: 'Rahul Sharma',
      phone: '919876543210',
      plan: '100 Mbps',
      monthlyAmount: 799,
    ),
    Customer(
      name: 'Aman Singh',
      phone: '919812345678',
      plan: '50 Mbps',
      monthlyAmount: 599,
    ),
  ];

  Future<void> sendWhatsAppReminder(Customer customer) async {
    final message =
        'Hello ${customer.name}, your fiber internet bill of ₹${customer.monthlyAmount} is due. Please make payment. - Network Fiber';

    final url =
        'https://wa.me/${customer.phone}?text=${Uri.encodeComponent(message)}';

    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void generateMonthlyBills() {
    for (var customer in customers) {
      customer.billGenerated = true;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Network Fiber Billing'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: generateMonthlyBills,
              child: const Text('Generate Monthly Bills'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: customers.length,
                itemBuilder: (context, index) {
                  final customer = customers[index];

                  return Card(
                    child: ListTile(
                      title: Text(customer.name),
                      subtitle: Text(
                        '${customer.plan} • ₹${customer.monthlyAmount}',
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          sendWhatsAppReminder(customer);
                        },
                        child: const Text('Send Reminder'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
