import 'package:faregoexp/intro/loginpage.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';


class introp2 extends StatefulWidget {
  introp2({super.key});

  @override
  _introp2State createState() => _introp2State();
}

class _introp2State extends State<introp2> {
  final controller = PageController();
  bool isLastPage = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFF33ADDBC),
        padding: const EdgeInsets.only(bottom: 70.0),
        child: PageView(
          controller: controller ,
          onPageChanged: (index){
            setState(() => isLastPage = index == 2);
          },
        children: [
          Container(
            color: Color(0xFF33ADDBC),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/qr-code 1.png'),
                  Container(
                    margin: const EdgeInsets.all(16.0),
                  child:Text(
                    'QR code scanners use pattern recognition technology to capture data from a QR code image and convert it into text or other formats. ',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: Color(0xFF33ADDBC),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/distance 1.png'),
                  Container(
                    margin: const EdgeInsets.all(16.0),
                  child:Text(
                    'Distance traveled is the total length of the path an object covers during its movement, from its initial point to its final point. ',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            color: Color(0xFF33ADDBC),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/images/cashless-payment 1.png'),
                  Container(
                    margin: const EdgeInsets.all(16.0),
                  child:Text(
                    'A passengers scans the QR code displayed by the merchant using their smartphones camera.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    bottomSheet: isLastPage
    ? TextButton(
      style: TextButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 1, 100, 9),
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: const Text('Get Started',
      
      style: TextStyle(fontSize: 24,
      color: Colors.white)
      ),
      onPressed: () async {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => loginpage()),
        );
      }
    )
     :Container(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child:SmoothPageIndicator(
              controller: controller,
              count: 3,
              effect: WormEffect(
                dotHeight: 10,
                dotWidth: 10,
                activeDotColor: Color(0xFF33ADDBC),
                dotColor: Colors.grey,
              ),
            )
          )
        ],
      )
    ),
      );
  }
}