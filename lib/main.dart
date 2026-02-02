import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}
class MainApp extends StatefulWidget{
  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  String displayText="No Text Data";
  List<String> tasklist=[
  ];
  TextEditingController txtc=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        appBar: AppBar(
          title: Text("Todo List App"),
          backgroundColor: Colors.blue,
          centerTitle: false,
        ),
  
        body:Column(
          children: [
            Row(
              children: [
               Expanded(
                child:   Container(
              padding: EdgeInsets.all(10),
            child: TextField(
              controller: txtc,
              decoration:InputDecoration(
                border:OutlineInputBorder(),
                label:Text("Enter a task"),
              ),

            ),
            ),
               ),
            MaterialButton(
              color: Colors.white,
              textColor: Colors.black,
              height: 50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(20)),
              onPressed: () {
                setState(() {
                  displayText=txtc.text;
                  tasklist.add(displayText);
                  txtc.clear();

                });
              },
              child: Text("CLICK"),
            ),

              ],
            ),
            
            Flexible(
              child: ListView.builder(
                itemCount: tasklist.length
              ,
                itemBuilder: (context, index){
                    return Row(
                children: [
              
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.all(10),
                      child: Text(tasklist[index]),
                    
                    ),
                  )        ,        MaterialButton(
                    child: Icon(Icons.delete,color:Colors.red,),
                    onPressed: (){
                      setState(() {
                        
                        tasklist.removeAt(index);
                      });
              
                    }
                  )
                ]
              );
                }
              ),
            )
           
          ],
        )

      ),
    );
    
  }
}


