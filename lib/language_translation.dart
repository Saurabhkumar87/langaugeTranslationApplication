import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class LanguageTranslationPage extends StatefulWidget {
  const LanguageTranslationPage({super.key});

  @override
  State<LanguageTranslationPage> createState() => _LanguageTranslationPageState();
}

class _LanguageTranslationPageState extends State<LanguageTranslationPage> {
  var languages = ['hindi','english','marathi'];
  var originlangauge = 'from';
  var destinationLangauge = 'To';
  var output = "";
  TextEditingController languageController = TextEditingController();
  void translate(String src , String dest , String input) async{
    GoogleTranslator translator = new GoogleTranslator();
    var translatation = await translator.translate(input , from: src , to: dest);
    setState(() {
      output = translatation.text.toString();
    });
    if(src=="--"|| dest =="--"){
      setState(() {
       output = ' Fail to translate';
      });
    }
  }
  String getLanguageCode(String language){
  if(language=="english"){
    return "en";
  }else if(language=="hindi"){
    return "hi";
  }else if(language =="marathi"){
    return "ma";
  }else{
    return "--";
  }


  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff10223d),
      appBar: AppBar(
        title: Text("langauage translator"),
        centerTitle: true,
        backgroundColor: Color(0xff1022e1),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 23,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  DropdownButton(focusColor: Colors.white,
                    iconEnabledColor: Colors.white,
                    iconDisabledColor: Colors.white,
                    hint: Text(
                      originlangauge , style: TextStyle(color: Colors.white),

                    ),
                    dropdownColor:Colors.white ,
                    icon: Icon(Icons.keyboard_arrow_down),
                    items: languages.map((String dropDownStringItem){
                    return DropdownMenuItem(
                    child: Text(dropDownStringItem),
                      value: dropDownStringItem,
                    );
                      },
                  ).toList(),
                    onChanged: (String? value){
                    setState(() {
                      originlangauge = value!;
                    });
                    }
                  ),
                  SizedBox(width: 40,),
                  Icon(Icons.arrow_right_alt_outlined, color: Colors.white, size: 40,),
                  SizedBox(width: 40,),


                  DropdownButton(focusColor: Colors.white,
                      iconEnabledColor: Colors.white,
                      iconDisabledColor: Colors.white,
                      hint: Text(
                        destinationLangauge , style: TextStyle(color: Colors.white),

                      ),
                      dropdownColor:Colors.white ,
                      icon: Icon(Icons.keyboard_arrow_down),
                      items: languages.map((String dropDownStringItem){
                        return DropdownMenuItem(
                          child: Text(dropDownStringItem),
                          value: dropDownStringItem,
                        );
                      },
                      ).toList(),
                      onChanged: (String? value){
                        setState(() {
                          destinationLangauge = value!;
                        });
                      }
                  ),
                ],
              ),
              SizedBox(height: 40,),
              Padding(padding: EdgeInsets.all(8),
                child: TextFormField(
                  cursorColor: Colors.white,
                  autofocus: false,
                  style: TextStyle(color:Colors.white),
                  decoration: InputDecoration(
                    labelText: "please enter your text",
                    labelStyle: TextStyle(fontSize: 15,color: Colors.white),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                        width: 1,
                      )
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                        width: 1,
                      )
                    ),
                    errorStyle: TextStyle(
                      color: Colors.red,
                      fontSize: 15,
                    )
                  ),
                  controller: languageController,
                  validator: (value) {
                    if(value ==null || value.isEmpty){
                      return "please enter text to translator";
                    }
                    return null;
                  }
                ),
              ),
             Padding(padding: EdgeInsets.all(8),
               child: ElevatedButton(
                   style:ElevatedButton.styleFrom(backgroundColor: Color(0xff2b3c5a)),
                   onPressed: (){
                 translate(getLanguageCode(originlangauge), getLanguageCode(destinationLangauge), languageController.text.toString()
                 );
               }, child: Text("Translate")),
             ),
              SizedBox(height: 20,),
              Text(
                "\n$output",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
