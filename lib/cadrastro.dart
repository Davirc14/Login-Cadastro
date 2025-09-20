import 'package:flutter/material.dart';
import 'package:tela_de_login/longin.dart';

class Cadrastro extends StatefulWidget {
  const Cadrastro({super.key});

  @override
  State<Cadrastro> createState() => _CadrastroState();
}

class _CadrastroState extends State<Cadrastro> {
  bool _isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Color.fromARGB(255, 253, 251, 251),
      body: SingleChildScrollView( 
        
        child: Column(
          children: [
            SizedBox(height: 150),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 120,
                  child: Image.network(
                    "https://imgs.search.brave.com/KAl8B9gXDcSUIOJyR_HfrajIz_yLt1i-atouSo60r4k/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9hc3Nl/dHMuc3RpY2twbmcu/Y29tL2ltYWdlcy81/ODBiNTg1YjJlZGJj/ZTI0YzQ3YjJjODku/cG5n",
                  ),
                ),
              ],
            ),
            SizedBox(height: 108),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 375,
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                    labelText: "Nome",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(color: Colors.black)
                    )
                  ),
                ),
              ),
            ),
        
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 375,
                child: TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                    labelText: "E-mail",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(color: Colors.black)
                    )
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                width: 375,
                child: TextField(
                  
                  obscuringCharacter: "*",
                  obscureText: !_isPasswordVisible,
        
                  decoration: InputDecoration(
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.grey,
                      ),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                    labelText: "Senha",
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(color: Colors.black)
        
                    )
                  ),
                ),
              ),
            ),
            SizedBox(height: 15),
            
             ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(350, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
              
                  backgroundColor: Colors.black87,
                ),
              
                onPressed: () {
                  print("butão entrar");
                },
                child: Text(
                  "Cadrastrar",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            
            SizedBox(height: 25),
        
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width * 0.5,
                  height: 1,
                  color: Colors.black54,
                ),
                Text("ou"),
                Container(
                  width: MediaQuery.of(context).size.width * 0.45,
                  height: 1,
                  color: Colors.black54,
                ),
              ],
            ),
            SizedBox(height: 18),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  maximumSize: Size(350, 70),
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
        
                  backgroundColor: Colors.white,
                ),
                onPressed: () {},
                label: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Fazer cadrastro com o Google",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(width: 8),
                    Image.network(
                      "https://imgs.search.brave.com/80DvCPHsKM5u5hVjnLlfbAMqqOuP84NiC71UfXxBbNI/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly90NC5m/dGNkbi5uZXQvanBn/LzAzLzkxLzc5LzI1/LzM2MF9GXzM5MTc5/MjU5M19CWWZFazhG/aHZmTnZYQzVFUkN3/MTY2cVJGYjhtWVd5/YS5qcGc",
                      height: 25,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Já tem uma conta?", style: TextStyle(fontSize: 15)),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => Longin())
                    );
                  },
                  child: Text(
                    " Entre!",
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.blue[600],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
