// import 'package:firsttest/model.dart';
// import 'package:firsttest/product_item.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:carousel_slider/carousel_slider.dart';

// class Home extends StatelessWidget {
//   const Home({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<String> items = [
//       "assets/banners/Slider 1.png",
//       "assets/banners/Slider 2.png",
//       "assets/banners/Slider 3.png",
//     ];
//     List<CategoryModel> category = [
//       CategoryModel(img: "assets/category/egg.png", name: "Eggs"),
//       CategoryModel(img: "assets/category/vegatbels.png", name: "Vegetables"),
//       CategoryModel(img: "assets/category/fruits.png", name: "Fruits"),
//       CategoryModel(img: "assets/category/luandry.png", name: "Laundry"),
//       CategoryModel(img: "assets/category/bavergas.png", name: "Beverages"),
//     ];
//     List<ProductModel> products = [
//       ProductModel(
//         img: "assets/fruits/banana.png",
//         name: "Banana",
//         price: "3.99",
//         rate: "5.0",
//         rateCount: "280",
//       ),
//       ProductModel(
//         img: "assets/fruits/orange.png",
//         name: "Orange",
//         price: "2.99",
//         rate: "4.0",
//         rateCount: "100",
//       ),
//       ProductModel(
//         img: "assets/fruits/papper.png",
//         name: "Papper",
//         price: "3.99",
//         rate: "5.0",
//         rateCount: "175",
//       ),
//     ];

//     return Scaffold(
//       appBar: AppBar(
//         leading: SizedBox.shrink(),
//         leadingWidth: 0,
//         title: Row(
//           children: [
//             SvgPicture.asset("assets/icons/motor.svg"),
//             SizedBox(width: 10),
//             Text("61 Hopper St", style: TextStyle(fontSize: 18)),
//             SizedBox(width: 10),
//             Icon(Icons.keyboard_arrow_down),
//             Spacer(),
//             SvgPicture.asset("assets/icons/basket.svg"),
//           ],
//         ),
//       ),
//       body: SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: Column(
//           children: [
//             /// banner
//             CarouselSlider.builder(
//               itemCount: items.length,
//               itemBuilder:
//                   (BuildContext context, int itemIndex, int pageViewIndex) =>
//                       Image.asset(items[itemIndex]),
//               options: CarouselOptions(
//                 height: 222,
//                 aspectRatio: 1,
//                 autoPlay: true,
//                 viewportFraction: 0.6,
//                 autoPlayInterval: Duration(seconds: 3),
//                 autoPlayAnimationDuration: Duration(seconds: 2),
//                 enlargeCenterPage: true,
//               ),
//             ),
//             SizedBox(height: 10),

//             /// category
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: List.generate(category.length, (index) {
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                     child: Column(
//                       children: [
//                         Container(
//                           decoration: BoxDecoration(
//                             color: Colors.grey.shade100,
//                             shape: BoxShape.circle,
//                           ),
//                           width: 100,
//                           height: 100,
//                           child: Padding(
//                             padding: const EdgeInsets.all(15.0),
//                             child: Image.asset(category[index].img, width: 50),
//                           ),
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           category[index].name,
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 10,
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }),
//               ),
//             ),
//             SizedBox(height: 20),

//             /// fruits title
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20.0),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Fruits",
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                   ),
//                   Text(
//                     "See All",
//                     style: TextStyle(color: Colors.green, fontSize: 17),
//                   ),
//                 ],
//               ),
//             ),

//             SizedBox(height: 20),

//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Row(
//                   children: List.generate(products.length, (index) {
//                     final item = products[index];
//                     return ProductItem(
//                       img: item.img,
//                       name: item.name,
//                       price: item.price,
//                       rate: item.rate,
//                       rateCount: item.rateCount,
//                     );
//                   }),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
