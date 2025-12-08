import 'package:firsttest/model.dart';
import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Fresh Products Category
    List<ProductModel> freshProducts = [
      ProductModel(
        name: "Banana",
        image:
            "https://images.unsplash.com/photo-1603833665858-e61d17a86224?w=400",
        price: "3.99",
        rate: "4",
        rateCount: "287",
      ),
      ProductModel(
        name: "Pepper",
        image:
            "https://images.unsplash.com/photo-1563565375-f3fdfdbefa83?w=400",
        price: "2.99",
        rate: "4",
        rateCount: "287",
      ),
      ProductModel(
        name: "Orange",
        image:
            "https://images.unsplash.com/photo-1580052614034-c55d20bfee3b?w=400",
        price: "1.99",
        rate: "4",
        rateCount: "287",
      ),
      ProductModel(
        name: "Egg",
        image:
            "https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?w=400",
        price: "1.99",
        rate: "4",
        rateCount: "287",
      ),
    ];

    // Vegetables Category
    List<ProductModel> vegetables = [
      ProductModel(
        name: "Tomato",
        image:
            "https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=400",
        price: "2.49",
        rate: "4.5",
        rateCount: "342",
      ),
      ProductModel(
        name: "Carrot",
        image:
            "https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=400",
        price: "1.79",
        rate: "4.2",
        rateCount: "198",
      ),
      ProductModel(
        name: "Broccoli",
        image:
            "https://images.unsplash.com/photo-1459411621453-7b03977f4bfc?w=400",
        price: "3.29",
        rate: "4.3",
        rateCount: "156",
      ),
      ProductModel(
        name: "Lettuce",
        image:
            "https://images.unsplash.com/photo-1622206151226-18ca2c9ab4a1?w=400",
        price: "2.19",
        rate: "4.1",
        rateCount: "203",
      ),
    ];

    // Dairy Products Category
    List<ProductModel> dairyProducts = [
      ProductModel(
        name: "Milk",
        image:
            "https://images.unsplash.com/photo-1550583724-b2692b85b150?w=400",
        price: "4.99",
        rate: "4.6",
        rateCount: "512",
      ),
      ProductModel(
        name: "Cheese",
        image:
            "https://images.unsplash.com/photo-1452195100486-9cc805987862?w=400",
        price: "5.49",
        rate: "4.7",
        rateCount: "423",
      ),
      ProductModel(
        name: "Yogurt",
        image:
            "https://images.unsplash.com/photo-1488477181946-6428a0291777?w=400",
        price: "3.99",
        rate: "4.4",
        rateCount: "389",
      ),
      ProductModel(
        name: "Butter",
        image:
            "https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?w=400",
        price: "6.29",
        rate: "4.5",
        rateCount: "267",
      ),
    ];

    // Bakery Category
    List<ProductModel> bakeryProducts = [
      ProductModel(
        name: "Bread",
        image:
            "https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400",
        price: "2.99",
        rate: "4.3",
        rateCount: "445",
      ),
      ProductModel(
        name: "Croissant",
        image:
            "https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=400",
        price: "3.49",
        rate: "4.6",
        rateCount: "298",
      ),
      ProductModel(
        name: "Bagel",
        image:
            "https://images.unsplash.com/photo-1551106652-a5bcf4b29ab6?w=400",
        price: "1.99",
        rate: "4.2",
        rateCount: "321",
      ),
      ProductModel(
        name: "Muffin",
        image:
            "https://images.unsplash.com/photo-1607958996333-41aef7caefaa?w=400",
        price: "2.49",
        rate: "4.4",
        rateCount: "276",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Go Home Button
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.arrow_back_ios_new, size: 20),
                  ),
                ),
              ),

              // Banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    "https://images.unsplash.com/photo-1542838132-92c53300491e?w=800",
                    width: double.infinity,
                    height: 150,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 150,
                        color: Colors.grey[300],
                        child: const Center(
                          child: Icon(
                            Icons.image,
                            size: 50,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Fresh Products Section
              CategorySection(
                title: "Fresh Products",
                products: freshProducts,
                color: Colors.green,
              ),

              const SizedBox(height: 24),

              // Vegetables Section
              CategorySection(
                title: "Fresh Vegetables",
                products: vegetables,
                color: Colors.orange,
              ),

              const SizedBox(height: 24),

              // Dairy Products Section
              CategorySection(
                title: "Dairy Products",
                products: dairyProducts,
                color: Colors.blue,
              ),

              const SizedBox(height: 24),

              // Bakery Section
              CategorySection(
                title: "Bakery",
                products: bakeryProducts,
                color: Colors.brown,
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class CategorySection extends StatelessWidget {
  final String title;
  final List<ProductModel> products;
  final Color color;

  const CategorySection({
    Key? key,
    required this.title,
    required this.products,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Category Title with colored indicator
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  // Navigate to see all products
                },
                child: Text(
                  "See All",
                  style: TextStyle(color: color, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // Product Slider
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            primary: false, // disable primary scroll controller
            shrinkWrap: true, // fit within the SizedBox
            physics:
                const BouncingScrollPhysics(), // optional: smooth scrolling
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return ProductCard(product: products[index]);
            },
          ),
        ),
      ],
    );
  }
}

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard({Key? key, required this.product}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image with favorite icon
          Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Image.network(
                    product.image,
                    height: 80,
                    width: 80,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 80,
                        width: 80,
                        color: Colors.grey[200],
                        child: const Icon(Icons.image, color: Colors.grey),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return SizedBox(
                        height: 80,
                        width: 80,
                        child: Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 3,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    size: 18,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),

          // Product Details
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                const SizedBox(height: 4),

                // Rating
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      product.rate,
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "(${product.rateCount})",
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Price and Add Button
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "\$${product.price}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
