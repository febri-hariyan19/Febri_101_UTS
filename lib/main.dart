import 'package:flutter/material.dart';

/// ===============================================================
/// MODEL DATA
/// ===============================================================
class Product {
  final String id;
  final String name;
  final String imageUrl;
  final double price;
  final double rating;
  final String category;

  const Product({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.rating,
    required this.category,
  });
}

/// ===============================================================
/// DATA KATEGORI & PRODUK
/// ===============================================================
final List<Map<String, dynamic>> categoryList = [
  {"name": "Makanan", "icon": Icons.fastfood},
  {"name": "Minuman", "icon": Icons.local_drink},
  {"name": "Elektronik", "icon": Icons.devices},
];

final List<Product> allProducts = [
  // MAKANAN
  Product(id: "m1", name: "Pizza Margherita", imageUrl: "pizza hut yum brand.jpg", price: 50000, rating: 4.5, category: "Makanan"),
  Product(id: "m2", name: "Burger Deluxe", imageUrl: "burger.jpg", price: 30000, rating: 4.3, category: "Makanan"),
  Product(id: "m3", name: "Ayam Geprek", imageUrl: "ayam.jpg", price: 18000, rating: 4.4, category: "Makanan"),
  Product(id: "m4", name: "Sushi Special", imageUrl: "sushi.jpg", price: 45000, rating: 4.8, category: "Makanan"),
  Product(id: "m5", name: "Rendang", imageUrl: "rendang.jpg", price: 30000, rating: 4.9, category: "Makanan"),

  // MINUMAN
  Product(id: "d1", name: "Kopi susu", imageUrl: "kopi susu.jpg", price: 5000, rating: 4.2, category: "Minuman"),
  Product(id: "d2", name: "Jus Jeruk", imageUrl: "jeruk.jpg", price: 8000, rating: 4.4, category: "Minuman"),
  Product(id: "d3", name: "Kopi Latte", imageUrl: "kopi susu.jpg", price: 15000, rating: 4.8, category: "Minuman"),
  Product(id: "d4", name: "Matcha Latte", imageUrl: "KJ-Matcha-Latte-4.jpg", price: 17000, rating: 4.6, category: "Minuman"),
  Product(id: "d5", name: "Cappuccino", imageUrl: "capucino.jpg", price: 16000, rating: 4.5, category: "Minuman"),

  // ELEKTRONIK
  Product(id: "e1", name: "Macbook Pro 14", imageUrl: "macbook.jpg", price: 3000000, rating: 4.7, category: "Elektronik"),
  Product(id: "e2", name: "Dell latitude Pro", imageUrl: "dell.jpg", price: 8000000, rating: 4.9, category: "Elektronik"),
  Product(id: "e3", name: "Asus", imageUrl: "dell.jpg", price: 1500000, rating: 4.7, category: "Elektronik"),
];

/// ===============================================================
/// MAIN APP
/// ===============================================================
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MyShop Mini',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xfff3f1ff),
      ),
      home: const MainScreen(),
    );
  }
}

/// ===============================================================
/// MAIN SCREEN + NAVBAR + DRAWER
/// ===============================================================
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<CartItem> _cartItems = [];

  void _addItem(Product product) {
    setState(() {
      final exist = _cartItems.indexWhere((i) => i.product.id == product.id);
      if (exist >= 0) {
        _cartItems[exist].quantity++;
      } else {
        _cartItems.add(CartItem(product: product));
      }
    });
  }

  void _removeItem(String id) {
    setState(() => _cartItems.removeWhere((i) => i.product.id == id));
  }

  void _clear() => setState(() => _cartItems.clear());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.network(
              "https://cdn-icons-png.flaticon.com/512/891/891462.png",
              height: 28,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            const Text("MyShop Mini"),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () =>
                showSearch(context: context, delegate: ProductSearchDelegate()),
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.purple],
                ),
              ),
              child: const Text("MENU UTAMA",
                  style: TextStyle(color: Colors.white, fontSize: 22)),
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.deepPurple),
              title: const Text("Settings"),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const SettingsPage())),
            ),
            ListTile(
              leading: const Icon(Icons.info, color: Colors.deepPurple),
              title: const Text("About"),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const AboutPage())),
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.deepPurple),
              title: const Text("Profile"),
              onTap: () => Navigator.push(
                  context, MaterialPageRoute(builder: (_) => const ProfilePage())),
            ),
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const HomePage(),
          CartPage(cartItems: _cartItems, removeItem: _removeItem, clearCart: _clear),
          const ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _selectedIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/// ===============================================================
/// HOME PAGE (Kategori)
/// ===============================================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          "Kategori Produk",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
          ),
          itemCount: categoryList.length,
          itemBuilder: (_, i) {
            final item = categoryList[i];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductListPage(category: item["name"]),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.deepPurple, Colors.purpleAccent],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 3)),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(item["icon"], color: Colors.white, size: 45),
                    const SizedBox(height: 10),
                    Text(
                      item["name"],
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

/// ===============================================================
/// LIST PRODUK PER KATEGORI
/// ===============================================================
class ProductListPage extends StatelessWidget {
  final String category;

  const ProductListPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final items = allProducts.where((p) => p.category == category).toList();

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.72,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: items.length,
        itemBuilder: (_, i) {
          final p = items[i];
          return GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)),
            ),
            child: Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                    child: Image.network(p.imageUrl, height: 120, fit: BoxFit.cover),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(p.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Text(
                    "Rp ${p.price.toStringAsFixed(0)}",
                    style: const TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// ===============================================================
/// DETAIL PRODUK
/// ===============================================================
class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final state = context.findAncestorStateOfType<_MainScreenState>();

    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Column(
        children: [
          Image.network(product.imageUrl, height: 260, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Text(product.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Rp ${product.price.toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 18, color: Colors.green)),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                state?._addItem(product);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("${product.name} ditambahkan ke keranjang")),
                );
              },
              child: const Text("Tambah ke Keranjang"),
            ),
          )
        ],
      ),
    );
  }
}

/// ===============================================================
/// CART PAGE
/// ===============================================================
class CartItem {
  final Product product;
  int quantity;
  CartItem({required this.product, this.quantity = 1});
}

class CartPage extends StatelessWidget {
  final List<CartItem> cartItems;
  final Function(String) removeItem;
  final VoidCallback clearCart;

  const CartPage(
      {super.key,
      required this.cartItems,
      required this.removeItem,
      required this.clearCart});

  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in cartItems) {
      total += item.product.price * item.quantity;
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Keranjang")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Keranjang kosong"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (_, i) {
                      final item = cartItems[i];
                      return ListTile(
                        leading: Image.network(item.product.imageUrl, width: 50),
                        title: Text(item.product.name),
                        subtitle: Text("Rp ${item.product.price.toStringAsFixed(0)} x ${item.quantity}"),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => removeItem(item.product.id),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text("Total: Rp ${total.toStringAsFixed(0)}",
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow,
                          foregroundColor: Colors.black,
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        onPressed: clearCart,
                        child: const Text("Bersihkan Keranjang"),
                      ),
                    ],
                  ),
                )
              ],
            ),
    );
  }
}

/// ===============================================================
/// SEARCH DELEGATE
/// ===============================================================
class ProductSearchDelegate extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(icon: const Icon(Icons.clear), onPressed: () => query = "")
      ];

  @override
  Widget? buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) {
    final results = allProducts
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (_, i) {
        final p = results[i];
        return ListTile(
          leading: Image.network(p.imageUrl, width: 50),
          title: Text(p.name),
          subtitle: Text("Rp ${p.price.toStringAsFixed(0)}"),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ProductDetailPage(product: p)),
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) => buildResults(context);
}

/// ===============================================================
/// SETTINGS, PROFILE, ABOUT PAGE
/// ===============================================================
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                    "https://cdn-icons-png.flaticon.com/512/747/747376.png")),
            SizedBox(height: 16),
            Text("Febri", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text("Email: febri@example.com"),
            SizedBox(height: 8),
            Text("No. HP: 08123456789"),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: const [
          ListTile(title: Text("Ubah Tema"), trailing: Icon(Icons.color_lens)),
          ListTile(title: Text("Notifikasi"), trailing: Icon(Icons.notifications)),
          ListTile(title: Text("Bahasa"), trailing: Icon(Icons.language)),
          ListTile(title: Text("Privasi"), trailing: Icon(Icons.lock)),
          ListTile(title: Text("Bantuan"), trailing: Icon(Icons.help)),
        ],
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("About")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text("MyShop Mini", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            Text("Versi: 1.0.0"),
            SizedBox(height: 5),
            Text("Aplikasi toko online sederhana menggunakan Flutter."),
            SizedBox(height: 5),
            Text("Dibuat oleh Febri, 2025."),
          ],
        ),
      ),
    );
  }
}
