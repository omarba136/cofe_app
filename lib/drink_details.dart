import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mcdonald_test/Componentes/toggel_widget.dart';
import 'package:mcdonald_test/model.dart';

class DrinkDetails extends StatefulWidget {
  final int initialIndex;
  const DrinkDetails({super.key, this.initialIndex = 0});

  @override
  State<DrinkDetails> createState() => _DrinkDetailsState();
}

class _DrinkDetailsState extends State<DrinkDetails> {
  late final PageController _controller;
  double _currentPage = 0;
  int? selectedSize;

  final drinks = DrinkModel.drinks;

  @override
  void initState() {
    super.initState();
    _currentPage = widget.initialIndex.toDouble();
    _controller = PageController(
      viewportFraction: 0.7, 
      initialPage: widget.initialIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final imageHeight = screenHeight * 0.5;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 80),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      drinks[_currentPage.round()].name,
                      style: const TextStyle(
                          fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    Text(drinks[_currentPage.round()].title),
                  ],
                ),
                Text(
                  "£${drinks[_currentPage.round()].price}",
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
      
          SizedBox(
            height: imageHeight,
            child: PageView.builder(
              controller: _controller,
              itemCount: drinks.length,
              scrollDirection: Axis.horizontal,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index.toDouble();
                });
              },
              itemBuilder: (context, index) {
                final scale = 1 - (_currentPage - index).abs() * 0.2;
                return Transform.scale(
                  scale: scale.clamp(0.8, 1.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                        drinks[index].image,
                        height: imageHeight,
                        fit: BoxFit.contain,
                      ),
                      Positioned(
                        bottom: -50,
                        child: Image.asset(
                          "assets/drinks/Ellipse 2.png",
                          height: imageHeight * 0.3,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedSize = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: selectedSize == index
                              ? Colors.orange
                              : Colors.white,
                          border: Border.all(
                              color: selectedSize == index
                                  ? Colors.orange
                                  : Colors.black),
                        ),
                        child: SvgPicture.asset(
                          "assets/Vector.svg",
                          color: selectedSize == index
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 40),
                Row(
                  children: [
                    Expanded(child: DrinkToggle()),
                    const SizedBox(width: 40),
                    Expanded(child: QuantitySelector()),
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

