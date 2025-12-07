import 'package:flutter/material.dart';

void main() {
  runApp(const UniqloApp());
}

class UniqloApp extends StatelessWidget {
  const UniqloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uniqlo App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.red,
      ),
      home: const ProductListPage(),
    );
  }
}

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  // ข้อมูลสินค้าแบบง่าย ๆ
  final List<Map<String, String>> products = const [
    {
      'name': 'UT Graphic T-Shirt',
      'category': 'T-Shirt',
      'price': '฿390',
      'image': 'assets/images/tshirt.png',
    },
    {
      'name': 'Smart Ankle Pants',
      'category': 'Pants',
      'price': '฿990',
      'image': 'assets/images/pants.png',
    },
    {
      'name': 'Ultra Light Down Jacket',
      'category': 'Jacket',
      'price': '฿2,490',
      'image': 'assets/images/jacket.png',
    },
    {
      'name': 'Easy Shorts',
      'category': 'Shorts',
      'price': '฿590',
      'image': 'assets/images/shorts.png',
    },
    {
      'name': 'Loungewear Set',
      'category': 'Loungewear',
      'price': '฿790',
      'image': 'assets/images/lounge.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Uniqlo List View'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            elevation: 2,
            child: ListTile(
              // รูปภาพด้านซ้าย
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  item['image']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              // ชื่อสินค้า
              title: Text(
                item['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              // หมวดหมู่ + ราคา
              subtitle: Text('${item['category']} • ${item['price']}'),
              // ไม่มี onTap เพราะไม่ต้องกดอะไร
            ),
          );
        },
      ),
    );
  }
}
