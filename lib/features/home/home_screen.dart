import 'package:flutter/material.dart';
import '../auth/login_toggle.dart';
import '../news/news_page.dart';
import 'search_content.dart';
import '../../widgets/product_card.dart';
import '../../widgets/news_card.dart';

class ECommerceHomePage extends StatefulWidget {
  const ECommerceHomePage({super.key});

  @override
  State<ECommerceHomePage> createState() => _ECommerceHomePageState();
}

class _ECommerceHomePageState extends State<ECommerceHomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showAnimatedLoginPopup(context);
    });
  }

  Widget buildCategory(IconData icon, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.grey.shade100,
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Text(
            "Mega Mall",
            style: TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.black),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.black,
              ),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(color: Colors.blue, height: 1),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SearchScreen(),
                    ),
                  );
                },
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search Product Name",
                      hintStyle: const TextStyle(color: Colors.grey),
                      suffixIcon: const Icon(Icons.search, color: Colors.black),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 0,
                        horizontal: 12,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.black,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Banner 1
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: [
                    Image.asset(
                      'assets/images/banner1.png',
                      height: 220,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 180,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2563EB),
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(100),
                            bottomRight: Radius.circular(100),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 24,
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Gatis Ongkir",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Selama PPKM!",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Periode Mei - Agustus 2021",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Categories
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Categories",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(color: Colors.blue, fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  buildCategory(Icons.fastfood, "Foods"),
                  buildCategory(Icons.card_giftcard, "Gift"),
                  buildCategory(Icons.checkroom, "Fashion"),
                  buildCategory(Icons.devices, "Gadget"),
                  buildCategory(Icons.computer, "Comp"),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Featured Products
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Featured Products",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(color: Colors.blue, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                children: const [
                  ProductCard(
                    imagePath: 'assets/images/pro1.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro2.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro3.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro1.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro2.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro3.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Banner 2
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/banner2.png',
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Best Sellers
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Best Sellers",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(color: Colors.blue, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                children: const [
                  ProductCard(
                    imagePath: 'assets/images/pro1.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro2.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro3.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro1.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro2.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro3.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Blue Promo Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.blue.shade700,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Modular\nHeadphone",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "Shop now  →",
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                    Image.asset(
                      'assets/images/pro2.png',
                      height: 300,
                      width: 170,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // New Arrivals
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "New Arrivals",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "See All",
                    style: TextStyle(color: Colors.blue, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                children: const [
                  ProductCard(
                    imagePath: 'assets/images/pro1.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro2.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro3.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro1.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro2.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                  ProductCard(
                    imagePath: 'assets/images/pro3.png',
                    name: "TMA–2 HD Wireless",
                    price: "Rp. 1.500.000",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Latest News
            sectionTitle("Latest News"),
            const NewsCard(
              title: "Philosophy That Addresses Topics Such As Goodness",
              subtitle: "Agar tetap kinclong, bodi motor ten...",
              date: "13 Jan 2021",
              imagePath: 'assets/images/News-1.png',
            ),
            const NewsCard(
              title:
                  "Many Inquiries Outside Of Academia Are Philosophical In The Broad Sense",
              subtitle: "In one general sense, philosophy is ass...",
              date: "13 Jan 2021",
              imagePath: 'assets/images/News-2.png',
            ),
            const NewsCard(
              title: "Tips Merawat Bodi Mobil agar Tidak Terlihat Kusam",
              subtitle: "Agar tetap kinclong, bodi motor ten...",
              date: "13 Jan 2021",
              imagePath: 'assets/images/News-3.png',
            ),
            // See All News Button
            Center(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NewsListScreen(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  side: BorderSide(color: Colors.grey.shade300),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: const Text(
                  'See All News',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
