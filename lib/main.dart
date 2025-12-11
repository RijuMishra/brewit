import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const BrewItApp());
}

class BrewItApp extends StatelessWidget {
  const BrewItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OrderBag(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const BrewItHome(),
      ),
    );
  }
}

class DrinkItem {
  final String label;
  final double cost;
  final IconData icon;

  DrinkItem(this.label, this.cost, this.icon);
}

class OrderBag extends ChangeNotifier {
  final List<DrinkItem> _bag = [];

  List<DrinkItem> get items => _bag;

  double get total =>
      _bag.fold(0, (sum, item) => sum + item.cost);

  void add(DrinkItem drink) {
    _bag.add(drink);
    notifyListeners();
  }

  void reset() {
    _bag.clear();
    notifyListeners();
  }
}

class BrewItHome extends StatelessWidget {
  const BrewItHome({super.key});

  @override
  Widget build(BuildContext context) {
    final drinks = [
      DrinkItem("Kickstart Espresso", 110, Icons.energy_savings_leaf),
      DrinkItem("Cloud Foam Cappu", 170, Icons.cloud),
      DrinkItem("Silky Latte Blend", 190, Icons.local_cafe),
      DrinkItem("ChocoRush Mocha", 210, Icons.coffee),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("BrewIt"),
        backgroundColor: Colors.brown.shade700,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag),
            onPressed: () {},
          )
        ],
      ),
      body: ListView.builder(
        itemCount: drinks.length,
        itemBuilder: (context, index) {
          final drink = drinks[index];

          return ListTile(
            leading: Icon(drink.icon, size: 32, color: Colors.brown.shade700),
            title: Text(drink.label),
            subtitle: Text("₹${drink.cost}"),
            trailing: ElevatedButton(
              onPressed: () {
                Provider.of<OrderBag>(context, listen: false).add(drink);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF3DEC9),
                foregroundColor: Colors.brown,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Add"),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.brown.shade200,
        child: Consumer<OrderBag>(
          builder: (context, bag, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.coffee, color: Colors.brown),
                    const SizedBox(width: 8),
                    Text("Selected: ${bag.items.length}",
                        style: const TextStyle(fontSize: 18)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.currency_rupee, color: Colors.brown),
                    Text("${bag.total}",
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
