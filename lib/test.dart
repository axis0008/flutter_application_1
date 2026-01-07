import 'package:flutter/material.dart';

class Test extends StatelessWidget {
  var nom = TextEditingController();
  var password = TextEditingController();

  build(context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 300,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  Text(
                    'Dossier Electronique médical - DEM',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: nom
                  , builder: (context, value, child) {
                    return Text(
                    'Bonjour ${nom.text}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 14, 14, 15),
                    ),
                  );
                  }
                  ),
                  TextField(
                    controller: nom,
                    decoration: InputDecoration(
                      labelText: 'Nom utilisateur',
                      icon: Icon(Icons.person),
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'Mot de passe',
                      icon: Icon(Icons.lock),
                    ),
                    obscureText: true,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      var accepted = await showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text('Condition d\'utilisation'),
                            content: Text('Vous devez accepter les conditions d\'utilisation pour continuer.'
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop(false);
                                },
                                child: Text('FERMER')
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop(true);
                                },
                                child: Text('ACCEPTER')
                              ),
                            ],
                          );
                        }
                        );
                      if (accepted) {
                        var nav = Navigator.of(context);
                          var route = MaterialPageRoute(
                            builder: (context) => Form()
                          );
                          nav.push(route);

                      }else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Connexion annulée.'))
                        );
                      }

                    },

                    child: Text('SUBMIT')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}



class Form extends StatelessWidget {
  var nom = TextEditingController();
  var prenom = TextEditingController();
  var dateNaissance = TextEditingController();
  var gravite = TextEditingController();

  build(context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 300,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: 12,
                children: [
                  Text(
                    'Formulaire Patient',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                  ValueListenableBuilder(
                    valueListenable: nom,
                    builder: (context, value, child) {
                      return Text(
                        'Patient: ${nom.text} ${prenom.text}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 14, 14, 15),
                        ),
                      );
                    },
                  ),
                  TextField(
                    controller: nom,
                    decoration: InputDecoration(
                      labelText: 'Nom',
                      icon: Icon(Icons.person),
                    ),
                  ),
                  TextField(
                    controller: prenom,
                    decoration: InputDecoration(
                      labelText: 'Prénom',
                      icon: Icon(Icons.person_outline),
                    ),
                  ),
                  TextField(
                    controller: dateNaissance,
                    decoration: InputDecoration(
                      labelText: 'Date de naissance',
                      icon: Icon(Icons.calendar_today),
                    ),
                  ),
                  TextField(
                    controller: gravite,
                    decoration: InputDecoration(
                      labelText: 'État de gravité',
                      icon: Icon(Icons.medical_services),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (nom.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Le nom est obligatoire'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      if (prenom.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Le prénom est obligatoire'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      if (dateNaissance.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('La date de naissance est obligatoire'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                      if (gravite.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('L\'état de gravité est obligatoire'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Informations enregistrées avec succès'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    child: Text('VALIDER'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
