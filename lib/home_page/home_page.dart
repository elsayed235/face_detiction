// import 'package:face_detiction_app/face_detector/face_detector.dart';
// import 'package:flutter/material.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({Key? key}) : super(key: key);
//
//   @override
//   State<HomePage> createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: const Text("Face Detector"),
//         ),
//         body: _body());
//   }
//
//   Widget _body() {
//     return Center(
//         child: SizedBox(
//       width: 350,
//       height: 80,
//       child: OutlinedButton(
//         style: ButtonStyle(
//             side: MaterialStateProperty.all(
//                 const BorderSide(color: Colors.blue, width: 1))),
//         onPressed: () => Navigator.push(context,
//             MaterialPageRoute(builder: (cxt) => const FaceDetectorPage())),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 10),
//               child: Icon(Icons.arrow_forward_ios_outlined, size: 24),
//             ),
//             Text(
//               "Go To Detector",
//               style: TextStyle(fontSize: 20),
//             ),
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 10),
//               child: Icon(Icons.arrow_back_ios_outlined, size: 24),
//             ),
//           ],
//         ),
//       ),
//     ));
//   }
// }
