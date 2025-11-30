import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';



class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  //-------------------------------------------

  final audio = AudioPlayer();
  Future<void> myPlayer(String music)async{
    try{
      await audio.stop();
      await audio.setAsset(music);
      await audio.play();
    }catch(e){
      print(e);
    };
  }

  Widget custom_Button(Color color, String text, music){
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(backgroundColor: color),
          onPressed: ()async{
          await myPlayer(music);
          },
          child: Container(height: 50, child: Center(child: Text(text, style: TextStyle(color: Colors.white, fontSize: 22))))
      ),
    );
  }

  //-------------------------------------------
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        //================================== assets/audio/sound_30.mp3


        body: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [

              Center(child: Text('Song Model & Playlist', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.red))),
              SizedBox(height: 20),


              Container(
                height: 300, width: double.maxFinite,
                color: Colors.grey,
              ),

              SizedBox(height: 20),
              custom_Button(Colors.pink, 'Music-1', 'assets/audio/sound_26.mp3'),
              custom_Button(Colors.pink, 'Music-2', 'assets/audio/sound_28.mp3'),
              custom_Button(Colors.pink, 'Music-3', 'assets/audio/sound_27.mp3'),

            ],
          ),
        ),


        //==================================
      ),
    );
  }
}
