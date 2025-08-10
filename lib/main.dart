import 'package:flutter/material.dart';

void main() => runApp(PosApp());

class PosApp extends StatefulWidget {
  @override
  _PosAppState createState() => _PosAppState();
}

class _PosAppState extends State<PosApp> {
  final List<OrderItem> order = [];

  final menu = const [
    OrderItem(name: 'Coffee', price: 3.5),
    OrderItem(name: 'Tea', price: 2.0),
    OrderItem(name: 'Sandwich', price: 5.0),
  ];

  void addItem(OrderItem item) {
    setState(() {
      order.add(item);
    });
  }

  double get total => order.fold(0, (sum, item) => sum + item.price);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Simple POS',
      home: Scaffold(
        appBar: AppBar(title: const Text('Simple POS')),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: menu.length,
                itemBuilder: (context, index) {
                  final item = menu[index];
                  return ListTile(
                    title: Text('${item.name} - \$${item.price.toStringAsFixed(2)}'),
                    trailing: ElevatedButton(
                      onPressed: () => addItem(item),
                      child: const Text('Add'),
                    ),
                  );
                },
              ),
            ),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: order.length,
                itemBuilder: (context, index) {
                  final item = order[index];
                  return ListTile(
                    title: Text(item.name),
                    trailing: Text('\$${item.price.toStringAsFixed(2)}'),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Total: \$${total.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headline6),
            )
          ],
        ),
      ),
    );
  }
}

class OrderItem {
  final String name;
  final double price;
  const OrderItem({required this.name, required this.price});
}
