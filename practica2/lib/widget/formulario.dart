import 'package:flutter/material.dart';
class formulario extends StatefulWidget {
  @override

  State<StatefulWidget> createState() {
    return disenio();
  }
}

class disenio extends State<formulario> {
  final TextEditingController nom1=TextEditingController();
  final TextEditingController nom2=TextEditingController();
  
    final _formKey = GlobalKey<FormState>();
    String? aplicarvalidacion(String? valor){
      if(valor==null||valor.isEmpty){
        return 'ingresa un dato';
      }
      final exp = RegExp (r'^[a-zA-Z]+$');
      if(!exp.hasMatch(valor)){
        return 'solo letras';
      }
      return null;
    }
    void validardatos(){
      if(_formKey.currentState?.validate()==false){
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('error')),
        );
      }else{
        ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('dato correcto')),
        );
      }

    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulario'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: nom1,
                keyboardType: TextInputType.text,
                decoration: InputDecoration(
                  labelText: 'escribe un nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              TextFormField(
                controller: nom2,
                decoration: InputDecoration(
                  labelText: 'escribe otro nombre',
                  border: OutlineInputBorder(),
                ),
                validator: aplicarvalidacion,
              ),
              SizedBox(height: 10,),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: validardatos,
                  label: Text('validar'),
                  icon: Icon(Icons.window),
                ),
              )
            ],
        ),
        ),
      )
    );
  }
}