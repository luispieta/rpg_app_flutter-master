import 'package:flutter/material.dart';

class CampoSelecao extends StatefulWidget {
  final String texto;
  final List listas;
  final String textoSelecionado;
  final ValueChanged<String?> onChange;


  const CampoSelecao({
    super.key,
    required this.texto,
    required this.listas,
    required this.textoSelecionado,
    required this.onChange
  });

  @override
  State<CampoSelecao> createState() => _CampoSelecaoState();
}

class _CampoSelecaoState extends State<CampoSelecao> {

  String get pronome => widget.texto == "Raça" ? "uma" : "um";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: widget.texto,
                border: const OutlineInputBorder(),
              ),  
              hint: Text("Escolha $pronome ${widget.texto}"), 
              initialValue: widget.onChange, 
              items: widget.listas.map((lista) {
                return DropdownMenuItem<String>(
                  value: lista,
                  child: Text(lista),
                );
              }).toList(),
              onChanged: widget.onChange,
            ),

            const SizedBox(height: 20),

          ]
      ),
    );
  }

}