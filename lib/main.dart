import 'package:flutter/material.dart';

void main() {
  runApp(const ResellBD());
}

class ResellBD extends StatelessWidget {
  const ResellBD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Resell BD',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

class Product {
  final String name;
  final String category;
  final double price;
  final double profit;
  final String image;

  Product(this.name, this.category, this.price,
      this.profit, this.image);
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  double wallet = 0;
  final List<Product> cart = [];
  final List<String> orders = [];

  final List<Product> products = [
    Product('Premium T-Shirt', 'Fashion', 450, 100,
        '👕'),
    Product('Smart Watch', 'Electronics', 1200, 250,
        '⌚'),
    Product('Wireless Earbuds', 'Electronics', 850, 150,
        '🎧'),
    Product('Ladies Bag', 'Fashion', 650, 120,
        '👜'),
    Product('Sports Shoes', 'Shoes', 1500, 300,
        '👟'),
    Product('Sunglasses', 'Fashion', 350, 80,
        '🕶️'),
  ];

  void addToCart(Product product) {
    setState(() {
      cart.add(product);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('কার্টে যোগ হয়েছে!')),
    );
  }

  void placeOrder() {
    if (cart.isEmpty) return;

    setState(() {
      for (var product in cart) {
        orders.add(product.name);
      }
      cart.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('ডেমো অর্ডার তৈরি হয়েছে!'),
      ),
    );
  }

  Widget homePage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.green.shade700,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome to Resell BD',
                  style: TextStyle(
                      color: Colors.white, fontSize: 23,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Start your reseller journey today!',
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: infoCard('Wallet Balance',
                  '৳${wallet.toStringAsFixed(0)}',
                  Icons.account_balance_wallet),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: infoCard('My Orders',
                  '${orders.length}', Icons.shopping_bag),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Text('Popular Products',
            style: TextStyle(
                fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Expanded(
          child: GridView.builder(
            itemCount: products.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.78,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final p = products[index];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(p.image,
                              style: const TextStyle(fontSize: 55)),
                        ),
                      ),
                      Text(p.name,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold)),
                      Text('ক্রয় মূল্য: ৳${p.price.toInt()}'),
                      Text('লাভ: ৳${p.profit.toInt()}',
                          style: const TextStyle(
                              color: Colors.green)),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () => addToCart(p),
                          child: const Text('Add to Cart'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget infoCard(String title, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Icon(icon, color: Colors.green, size: 28),
            const SizedBox(height: 8),
            Text(title),
            Text(value,
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18)),
          ],
        ),
      ),
    );
  }

  Widget cartPage() {
    return Column(
      children: [
        Expanded(
          child: cart.isEmpty
              ? const Center(child: Text('Your cart is empty'))
              : ListView.builder(
                  itemCount: cart.length,
                  itemBuilder: (context, index) {
                    final p = cart[index];
                    return ListTile(
                      leading: Text(p.image,
                          style: const TextStyle(fontSize: 30)),
                      title: Text(p.name),
                      subtitle: Text('৳${p.price.toInt()}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          setState(() => cart.removeAt(index));
                        },
                      ),
                    );
                  },
                ),
        ),
        Text('Total: ৳${cart.fold<double>(0,
            (sum, p) => sum + p.price).toStringAsFixed(0)}'),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: cart.isEmpty ? null : placeOrder,
          child: const Text('Place Order'),
        ),
      ],
    );
  }

  Widget ordersPage() {
    return orders.isEmpty
        ? const Center(child: Text('No orders yet'))
        : ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) => ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: Text(orders[index]),
              subtitle: const Text('Demo order'),
            ),
          );
  }

  Widget walletPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.account_balance_wallet,
              size: 65, color: Colors.green),
          const SizedBox(height: 15),
          const Text('My Wallet',
              style: TextStyle(fontSize: 22)),
          Text('৳${wallet.toStringAsFixed(2)}',
              style: const TextStyle(
                  fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          const Text('Deposit and withdrawal require backend setup.'),
        ],
      ),
    );
  }

  Widget profilePage() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 40,
            child: Icon(Icons.person, size: 45),
          ),
          SizedBox(height: 15),
          Text('Resell BD User',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold)),
          Text('Welcome to Resell BD'),
          SizedBox(height: 15),
          Text('Referral Code: RESELLBD2026'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      homePage(),
      cartPage(),
      ordersPage(),
      walletPage(),
      profilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resell BD',
            style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              setState(() => selectedIndex = 1);
            },
            icon: Badge(
              label: Text('${cart.length}'),
              child: const Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14),
        child: pages[selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.shopping_cart), label: 'Cart'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long), label: 'Orders'),
          NavigationDestination(
              icon: Icon(Icons.wallet), label: 'Wallet'),
          NavigationDestination(
              icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
