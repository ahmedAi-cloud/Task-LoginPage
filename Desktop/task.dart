import 'package:flutter/material.dart';
import 'Registration.dart';

class Task extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
} 

class LoginScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          
          Image.asset("images/logo_task.png"
          ,width: 200,height: 300,),
  
          Center(
            
              child: Column(
                
                
                
                mainAxisSize: MainAxisSize.min,
                children: [
                  
                  
                  Text("Welcom",style: TextStyle(fontSize: 40),),
                  SizedBox(height: 20),
                  TextField(
                    
                    decoration: const InputDecoration(
                      labelText: 'Username',
                     
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.person),
                    ),
                  ),

                  const SizedBox(height: 15),

                  TextField(
                   
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                     
                      
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.lock),
                    ),
                  ),

                  const SizedBox(height: 10),



                     Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      
                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => Registration(),
                          ),
                          );
                        },
                        child:
                         const Text("Forget Password",style: TextStyle(color: Colors.blue,fontSize: 17)),
                        
                      )
                    ],
                  ),
          
                  

                  

                  const SizedBox(height: 20),

                  SizedBox(
                    width: 300,
                    child: ElevatedButton(
                      
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor:Colors.blue ,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                      child: const Text('Login',
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20,),
            Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(
                            builder: (context) => Registration(),
                          ),
                          );
                        },
                        child:
                         const Text("Register",style: TextStyle(color: Colors.blue,fontSize: 17)),
                        
                      )
                    ],
                  ),
          

        ],
      ),
    );
  }
}
