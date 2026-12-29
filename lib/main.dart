import 'package:flutter/material.dart';

void main() {
  runApp(const SnehApp());
}

class SnehApp extends StatelessWidget {
  const SnehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sneh Perfume Lotion',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF6A1B9A),
        useMaterial3: true,
      ),
      home: const SnehShopScreen(),
    );
  }
}

class SnehShopScreen extends StatefulWidget {
  const SnehShopScreen({super.key});

  @override
  State<SnehShopScreen> createState() => _SnehShopScreenState();
}

class _SnehShopScreenState extends State<SnehShopScreen> {
  int rosyQty = 1;
  int vanillaQty = 0;
  String deliveryMethod = 'Free Delivery (Phnom Penh)';
  final nameCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  int get totalBoxes => rosyQty + vanillaQty;

  double get totalPrice {
    if (totalBoxes == 0) return 0;
    final pairs = totalBoxes ~/ 2;
    final remainder = totalBoxes % 2;
    return (pairs * 25.0) + (remainder * 15.0);
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    addressCtrl.dispose();
    super.dispose();
  }

  void _submitOrder() {
    if (totalBoxes == 0) return;
    final suffix = DateTime.now().millisecondsSinceEpoch.toString();
    final orderCode = '#SN-${suffix.substring(suffix.length - 4)}';
    final customerName = nameCtrl.text.trim().isEmpty ? 'អតិថិជន' : nameCtrl.text.trim();
    final address = addressCtrl.text.trim().isEmpty ? 'ភ្នំពេញ' : addressCtrl.text.trim();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('វិក្កយបត្រកម្ម៉ង់ Sneh'),
        content: Text(
          'លេខកូដ: $orderCode\n'
          'ឈ្មោះ: $customerName\n'
          'ទីតាំង: $address\n'
          'Rosy Violet: $rosyQty  |  Black Vanilla: $vanillaQty\n'
          'ចំនួនសរុប: $totalBoxes ប្រអប់\n'
          'តម្លៃសរុប: \$${totalPrice.toStringAsFixed(0)}\n'
          'ដឹកជញ្ជូន: $deliveryMethod\n'
          'បង់ប្រាក់: KHQR (BROS NOP - KHR / USD)',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('យល់ព្រម'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sneh Perfume Lotion')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              title: Text('ប្រូម៉ូសិនពិសេស · ដឹកជញ្ជូនឥតគិតថ្លៃ'),
              subtitle: Text('1 ប្រអប់ = \$15  |  2 ប្រអប់ (ចម្រុះក្លិនបាន) = \$25'),
            ),
          ),
          const SizedBox(height: 12),
          _qtyTile(
            'Rosy Violet',
            'ក្លិនផ្កាឈូកក្រអូបស្រទន់',
            rosyQty,
            (v) => setState(() => rosyQty = v),
          ),
          _qtyTile(
            'Black Vanilla',
            'ក្លិនវ៉ានីឡាផ្អែមក្រអូបយូរ',
            vanillaQty,
            (v) => setState(() => vanillaQty = v),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(
              labelText: 'ឈ្មោះអតិថិជន',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: addressCtrl,
            decoration: const InputDecoration(
              labelText: 'ទីតាំងដឹកជញ្ជូន (ភ្នំពេញ)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String>(
            initialValue: deliveryMethod,
            decoration: const InputDecoration(
              labelText: 'សេវាដឹកជញ្ជូន',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Free Delivery (Phnom Penh)',
                child: Text('Free Delivery (Phnom Penh)'),
              ),
              DropdownMenuItem(
                value: 'Express Courier',
                child: Text('Express Courier'),
              ),
            ],
            onChanged: (v) => setState(() => deliveryMethod = v ?? deliveryMethod),
          ),
          const SizedBox(height: 16),
          Text(
            'សរុប: $totalBoxes ប្រអប់ — \$${totalPrice.toStringAsFixed(0)}',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: totalBoxes == 0 ? null : _submitOrder,
            child: const Text('បញ្ជាទិញ & បង្ហាញ KHQR (BROS NOP)'),
          ),
        ],
      ),
    );
  }

  Widget _qtyTile(
    String title,
    String subtitle,
    int qty,
    ValueChanged<int> onChanged,
  ) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: qty > 0 ? () => onChanged(qty - 1) : null,
              icon: const Icon(Icons.remove),
            ),
            Text('$qty', style: const TextStyle(fontSize: 16)),
            IconButton(
              onPressed: () => onChanged(qty + 1),
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
