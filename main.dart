import 'package:flutter/material.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
   MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0;
  String inputValue = "";
  String calVal = "";
  String op = "";
  @override
  Widget build(BuildContext context) {
   size = MediaQuery.of(context).size.width / 5;
    return MaterialApp(
      home: Scaffold(
       backgroundColor: Colors.black,
       body: Column(
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 20,top: 200),
            alignment: Alignment.bottomRight,
            child: Text(
              inputValue,
            style: TextStyle(color: Colors.white,
            fontSize: 100)
          ) ,
          ),
          Expanded(child:
          Container(
            child: Text("---------------------------------------------------------------------------------------------------",
            style: TextStyle(color:Colors.white)
            )
            ),
          ),
          
          Container(
            margin: EdgeInsets.only(bottom: 10),
            child: Column(
              children: [
                
                Row(
                  children: [
                   CalcButton("7",Colors.white38),
                   CalcButton("8",Colors.white38),
                   CalcButton("9",Colors.white38),
                   CalcButton("x",const Color.fromARGB(255, 215, 181, 129)),
                    ]
                  ),
                  Row(
                  children: [
                   CalcButton("4",Colors.white38),
                   CalcButton("5",Colors.white38),
                   CalcButton("6",Colors.white38),
                   CalcButton("-",const Color.fromARGB(255, 215, 181, 129)),
                    ]
                  ),
                  Row(
                  children: [
                   CalcButton("1",Colors.white38),
                   CalcButton("2",Colors.white38),
                   CalcButton("3",Colors.white38),
                   CalcButton("+",const Color.fromARGB(255, 215, 181, 129)),
                    ]
                  ),
                  Row(
                  children: [
                   CalcButton("0",Colors.white38),
                   CalcButton(".",Colors.white38),
                   CalcButton("=",Colors.orange),
                   CalcButton("/",const Color.fromARGB(255, 215, 181, 129)),
                    ]
                  )
                ],
              ),
          )
            ,Container(margin:EdgeInsets.only(bottom: 10),child: CalcButton("❌", Colors.black))
          ],
        )
      ),
    );
  }

  Widget CalcButton (String text, Color bgColor) {
    return  InkWell(
      onTap: () {

        if(text=="❌"){
          setState(() {
            inputValue="";
            calVal="";
            op="";
          });
        }
        else if(text == "+" || text == "-" || text == "x" || text == "/"){
          setState(() {
            calVal = inputValue;
          inputValue = "";
          op=text;
          });
          
        }
        else if (text == "="){
          setState(() {
            double calc = double.parse(calVal);
            double input = double.parse(inputValue);
            if (op == "+"){
              inputValue = (calc + input).toString();
            }
            else if (op == "-"){
              inputValue = (calc - input).toString();
            }
            else if (op == "x"){
              inputValue = (calc * input).toString();
            }
            else if (op == "/"){
              inputValue = (calc / input).toString();
            }
          });
        }
        else{
        setState(() {
          inputValue = inputValue + text;
        });
        }
      },
      child: Container(
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      margin: EdgeInsets.all(10),
                      height: size,
                      width: size,
                      alignment: Alignment.center,
                      child:  Text(text,
                      style: TextStyle(color: Colors.white,fontSize: 30),
                        )
                      ),
    );
  }
}
