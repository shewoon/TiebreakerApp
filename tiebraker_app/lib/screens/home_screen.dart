import 'package:flutter/material.dart';
import 'package:tiebraker_app/screens/processing screen.dart';


class HomeScreen extends StatefulWidget{
  const HomeScreen ({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold (
      appBar: AppBar(title: const Text(' ▌║█║▌│║▌│║▌║▌█║тιєвяєαкєя ▌│║▌║▌│║║▌█║▌║█')),
      body: Padding(
        padding: const EdgeInsets.all(60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: '𝓦𝓱𝓪𝓽 𝓬𝓱𝓸𝓲𝓬𝓮 𝓪𝓻𝓮 𝔂𝓸𝓾 𝓶𝓪𝓴𝓲𝓷𝓰?'),
            ),
            const SizedBox(height: 55),
            ElevatedButton(
              onPressed: () {
                if (_controller.text.isNotEmpty) {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=> ProcessingScreen(decision: _controller.text)));
                }
              },

              child: const Text('𝚃𝚊𝚕𝚔 𝚖𝚎 𝚝𝚑𝚛𝚘𝚞𝚐𝚑 𝚝𝚑𝚒𝚜'),
            ),
          ],
        ),

      ),
    );
  }
}