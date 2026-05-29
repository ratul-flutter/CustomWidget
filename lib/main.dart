
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
Widget build(BuildContext context) {
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
           ImageText(
             imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRAQDLKnQdqBzbGs3Ic6A6VPbWcYOjlJFAfOg&s",
             badgeText: "Top Destination",
             title: "Capital of Pakistan",
             location: "Islamabad, Pakistan",
             description: "Islamabad is the capital city of Pakistan,\nknown for its modern architecture, beautiful parks,\nand peaceful environment.",
           ),
           SizedBox(height: 30),
           
           ImageText(
             imageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHNM16si-wIgYncfwgDZLCnpFEcWDQhNvJnw&s",
             badgeText: "Top Destination",
             title: "New Delhi",
             location: "University of California",
             description: "New Delhi is the vibrant capital city of India,\n famous for its rich history, iconic landmarks,\n colorful culture, and delicious street food.",
           ),
           SizedBox(height: 30,),


           SizedBox(height: 30,),
/* =================== Form Working Start ================= */
           Form(
             key: formKey,
             child: Column(
               children: [
                 TextFormField(
                   inputFormatters: [
                     FilteringTextInputFormatter.digitsOnly,
                   ],
                   controller: phoneController,
                   keyboardType: TextInputType.phone,

                   decoration: InputDecoration(
                     labelText: "Phone",
                     hintText: "Your phone number input",
                     helperText: "phone",
                     labelStyle: TextStyle(
                       color: Colors.pink,
                     ),
                     hintStyle: TextStyle(
                       fontSize: 18,
                       color: Colors.orange,
                     ),
                     helperStyle: TextStyle(
                       color: Colors.pink,
                     ),
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                     ),
                     filled: true,
                     fillColor: Colors.grey.withValues(alpha: 0.23),

                     prefixIcon: Icon(Icons.phone),
                     suffixIcon: Icon(Icons.check),

                     enabledBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.blue,
                         width: 3,
                       ),
                     ),
                     focusedBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.blueGrey, // Focus হলে এই color হবে
                         width: 3,
                       ),
                     ),
                     errorBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.red,
                         width: 3,
                       ),
                     ),
                     focusedErrorBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.amberAccent,
                         width: 3,
                       ),
                     ),
                   ),
                   validator: (value) {
                     if(value == null || value.isEmpty){
                       return "Please phone number";
                     }else if(!value.startsWith("01") || value.length != 11) {
                       return "Please input BD number";
                     }else{
                       return null;
                     }
                   },
                 ),
                 SizedBox(height: 15,),


                 TextFormField(
                   controller: passwordController ,
                   keyboardType: TextInputType.visiblePassword,
                   obscureText: true,

                   decoration: InputDecoration(
                     labelText: "Password",
                     hintText: "Your password input",
                     helperText: "Password",
                     labelStyle: TextStyle(
                       color: Colors.pink,
                     ),
                     hintStyle: TextStyle(
                       fontSize: 18,
                       color: Colors.orange,
                     ),
                     helperStyle: TextStyle(
                       color: Colors.pink,
                     ),
                     border: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                     ),
                     filled: true,
                     fillColor: Colors.grey.withValues(alpha: 0.23),

                     prefixIcon: Icon(Icons.phone),
                     suffixIcon: Icon(Icons.check),

                     enabledBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.blue,
                         width: 3,
                       ),
                     ),
                     focusedBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.blueGrey, // Focus হলে এই color হবে
                         width: 3,
                       ),
                     ),
                     errorBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.red,
                         width: 3,
                       ),
                     ),
                     focusedErrorBorder: OutlineInputBorder(
                       borderRadius: BorderRadius.circular(25),
                       borderSide: BorderSide(
                         color: Colors.amberAccent,
                         width: 3,
                       ),
                     ),
                   ),
                   validator: (value) {
                     if(value == null || value.isEmpty){
                       return "Please password";
                     }else if(value.length <= 6) {
                       return "Please input BD number";
                     }else{
                       return null;
                     }
                   },
                 ),
               ],
             ),
           ),
           ElevatedButton(
             onPressed: () {
               if(formKey.currentState!.validate()) {
                 print("Phone: ${phoneController.text}");
                 print("Password: ${passwordController.text}");
               }
             },
               child: Text("Submit"),
           ),
           ElevatedButton(
             onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (_) => CheckPage()),
               );
             },
             child: Text("Go Second Page"),
           ),
         ],
       ),
     ),
   );
  }
}



class ImageText extends StatelessWidget {
  final String imageUrl;
  final String badgeText;
  final String title;
  final String location;
  final String description;

  const ImageText({
    super.key,
    required this.imageUrl,
    required this.badgeText,
    required this.title,
    required this.location,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(15),

        image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
        ),
        boxShadow: const [ BoxShadow(
            color: Colors.black,
            blurRadius: 15,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
              colors: [
                Colors.black.withValues(alpha: 0.1),
                Colors.black.withValues(alpha: 0.50),
              ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:EdgeInsets.symmetric(
                     horizontal: 20,
                     vertical: 10,
                    ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(badgeText, style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(title, style: TextStyle(
                   fontSize: 22,
                   fontWeight: FontWeight.bold,
                   color: Colors.white,
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.yellow, size: 20,),
                    SizedBox(width: 8,),
                    Text(location,style: TextStyle(
                       color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Text(description, style: TextStyle(
                   color: Colors.white,
                  ),
                ),

                Row(
                  children: [
                    ElevatedButton.icon(onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                        icon: Icon(Icons.travel_explore),
                        label: Text("Explore"),
                    ),
                    SizedBox(width: 18,),

                    Container(
                      padding: EdgeInsets.all(6),

                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(Icons.play_arrow, color: Colors.white,),
                    )
                  ],
                ),
              ],
            ),


            // right side working
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.favorite, color: Colors.red,),
                      ),
                      SizedBox(width: 10),

                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.inbox, color: Colors.yellow,),
                      ),
                    ],
                  ),

                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("4.9 Rating",style: TextStyle(
                           color: Colors.white,
                           fontWeight: FontWeight.bold,
                           fontSize: 18,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(Icons.favorite, color: Colors.red,),
                            SizedBox(width: 8,),
                            Text("10K Reviews",style: TextStyle(
                               color: Colors.white,
                              ),
                            ),
                          ],
                        )
                      ],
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


class CheckPage extends StatelessWidget {
  const CheckPage({super.key});

  @override
Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.delete),

        title: Text("Second Page"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        centerTitle: true,

        actions: [
          Icon(Icons.settings),
          SizedBox(width: 12,),
          Icon(Icons.school),
          SizedBox(width: 12,),
          Icon(Icons.food_bank),
          SizedBox(width: 20),
        ],
      ),

      body: SingleChildScrollView(
       // scrollDirection: Axis.horizontal,
        child: Column(
          children: [
            Card(
              child: ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.phone),
                ),
                title: Text("Md Ratul"),
                subtitle: Text("01954146833"),
                trailing: Icon(Icons.delete),
              ),
            ),

            Card(
              child: ListTile(
                leading: Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.phone)
                ),
                title: Text("Md Riaj Chaudhay"),
                subtitle: Text("01954146833"),
                trailing: Icon(Icons.delete),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => NextPage()),
                );
              },
                child: Text("Next Page"),
            ),
            SizedBox(height: 20,),

            ElevatedButton(
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: Text("Riaz"),
            ),
          SizedBox(height: 20,),



            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,

              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),

              children: [
                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),

                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),

                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: Colors.red,
                  ),
                  child: Container(
                    height: 5,
                    width: 5,
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),

                Container(
                  height: 10,
                  width: 10,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),

            ListView.separated(
              itemCount:6,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, intex) {
                return Card(
                  child: ListTile(
                    leading: Icon(Icons.phone),
                    title: Text("Md Siyam Chaudhary"),
                    subtitle: Text("01954716824"),
                    trailing: Icon(Icons.delete),
                  ),
                );
              },
              separatorBuilder:(context, index){
                      return SizedBox(height: 20,);
              },
            ),

          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_max),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cookie),
            label: "Cookie",
          ),
        ],
      ),
    );
  }
}


class NextPage extends StatelessWidget {
  const NextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Back Page"),
            ),
            SizedBox(height: 20,),

            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,

                padding: EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                side: BorderSide(
                  color: Colors.purple,
                  width: 3,
                ),
              ),
              child: Text("Go First Page"),
            ),
          ],
        ),
      ),
    );
  }
}