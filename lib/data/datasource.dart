import 'dart:convert';

import 'package:advicely/data/model.dart';
import 'package:http/http.dart' as http;

Future<Conseil> genererConseil() async {
  final client = http.Client();
  final uri = "https://api.api-ninjas.com/v1/advice";
  final cle = "VzMHuRT1bg6Vk3q2oOkPJKagzTQWNe4NOzZOWo9k";
  final reponse = await client.get(Uri.parse(uri), headers: {"X-Api-Key": cle});
  final json =
      jsonDecode(utf8.decode(reponse.bodyBytes))
          as Map; //L'api ne retournera rien dans dans ce cas 

  return Conseil.fromJSON(json);
}

Future<String> traduireEnFrancais(String texte) async {
  final query = Uri.encodeComponent(texte);

  final uri = Uri.parse(
    "https://api.mymemory.translated.net/get?q=$query&langpair=en|fr",
  );

  final reponse = await http.get(uri);

  if (reponse.statusCode == 200) {
    final json = jsonDecode(reponse.body);
    return json["responseData"]["translatedText"];
  } else {
    throw Exception("Erreur traduction");
  }
}
