import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Hoja de vida"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://imgs.search.brave.com/hefwdXqdTJo4zHsfrWORjh8ZQUdlhF1fTRmz1tK1vkI/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2E3Lzdl/LzQzL2E3N2U0Mzhm/ODAyNTJmZGM2YmY3/OTUyMTFlNGVkNzk3/LmpwZw",
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Identificacion",
                  hintText: "solo numeros",
                  icon: Icon(Icons.numbers),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Nombre",
                  hintText: "ABCDE",
                  icon: Icon(Icons.abc),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Correo",
                  hintText: "ejemplo@gmail.com",
                  icon: Icon(Icons.sign_language),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: TextField(
                decoration: InputDecoration(
                  labelText:
                      "Identificacion", // ← Puedes cambiarlo a "Teléfono" si lo deseas
                  hintText: "9292930",
                  icon: Icon(Icons.umbrella_outlined),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                // Muestra el SnackBar al presionar el botón
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Registrado exitosamente'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Registrar'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
