import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MyHomePage(),
        '/second': (context) => const SecondPage(),
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.grey),
              padding: EdgeInsets.all(20),
              child: Center(
                child: Column(
                  children: [
                    Text(
                      "ข้อมูลส่วนตัว",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(80),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          "https://lh3.googleusercontent.com/a/ACg8ocLOOutMFalO8tBbucOyfgFDP1Rj-Ji819dFnDFgqt_0xAGTrX5W=s288-c-no",
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "CHATCHANOK KENCHAI",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Chatchanok.kenchai@e-tech.ac.th",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            Column(
              children: [
                //เบอร์
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.greenAccent[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.phone, size: 40, color: Colors.green),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "เบอร์",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("012-345-678-9101"),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                //วันเกิด
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.pinkAccent[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.cake, size: 40, color: Colors.pink),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "วันเกิด",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("4 / 07 / 2005"),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 30),
                //ที่อยู่

                // ที่อยู่
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.yellow[200],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.location_on,
                          size: 40,
                          color: Colors.orange,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "ที่อยู่",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("ชลบุรี"),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                //วิทลัย
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.purple[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.school,
                          size: 40,
                          color: Colors.purple,
                        ),
                      ),
                      SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "การศึกษา",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("วิทยาลัยอีเทค"),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/second'),
                  child: Text("NEXT"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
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

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCEEFE), //ใส่สีพื้นหลัง
      body: SafeArea(
        //เลี่ยงขอบจอ
        child: SingleChildScrollView(
          //ทำให้เนื้อหาเลื่อนขึ้นลงได้
          padding: EdgeInsets.all(30), //เว้นระยะห่างทุกด้าน
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start, //จัดทุกตำแหน่งให้อยู่ซ้าย
            children: [
              const SizedBox(height: 20),

              //  รูปโปรไฟล์
              SizedBox(height: 10),

              Row(
                crossAxisAlignment: CrossAxisAlignment
                    .center, //จัดให้ตัว children มั้งหมดอยู่ตรงกลาง
                children: [
                  Container(
                    padding: EdgeInsets.all(6), //เว้นระยะรอบรูป
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        80,
                      ), //ทำ Container ให้มุมโค้ง (แต่จะไม่มีสีหรือกรอบ)
                    ),
                    child: ClipOval(
                      //ตัดรุปให้เป็นวงกลม
                      child: Image.network(
                        "https://lh3.googleusercontent.com/a/ACg8ocLOOutMFalO8tBbucOyfgFDP1Rj-Ji819dFnDFgqt_0xAGTrX5W=s288-c-no",
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  //ยอดฟอลและถูกใจ
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              "5",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "กำลังติดตาม",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),

                        // เส้นแบ่ง
                        SizedBox(
                          height: 40,
                          child: VerticalDivider(
                            color: Colors.grey,
                            thickness: 1,
                            width: 12, // 🔧 ลดจาก 20 → 12
                          ),
                        ),

                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              "828.1 K",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "ผู้ติดตาม",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),

                        // เส้นแบ่ง
                        SizedBox(
                          height: 40,
                          child: VerticalDivider(
                            color: Colors.grey,
                            thickness: 1,
                            width: 12, // 🔧 ลดเหมือนกัน
                          ),
                        ),

                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Text(
                              "329.9 K",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "ถูกใจทั้งหมด",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              //ชื่อ
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.start, //กำหนดระยะห่างจากขอบ
                children: const [
                  Text(
                    "Chatchanok kenchai",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ), //กำหนดขนาดและตัวหนา
                  ),
                  SizedBox(width: 5), //เว้นระยะห่างระหว่างชื่อกับไอคอน
                  Icon(
                    Icons.check_circle,
                    color: Colors.blue,
                    size: 20,
                  ), //ใส่ไอคอน ใส่สีและขนาด
                ],
              ),

              const SizedBox(height: 5),

              //ส่วนชื่อที่มี@
              const Text(
                "@Chatchanok15",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ), //กำหนดขนาดและสี
              ),

              const SizedBox(height: 20),

              //ปุ่มแชร์-ติดตาม
              Row(
                //จัดปุ่มแชร์และติดตามให้อยู่ในแนวนอน
                mainAxisAlignment: MainAxisAlignment.start, //เว้นระยะห่างจากขอบ
                children: [
                  // ปุ่มติดตาม
                  Container(
                    //สร้างกรอบให้ปุ่ม
                    width: 200,
                    height: 45, //กำหนดขนาด
                    decoration: BoxDecoration(
                      color: Colors.green[600], //กำหนดสี
                      borderRadius: BorderRadius.circular(
                        8,
                      ), //ทำให้ขอบปุ่มมีความมน
                    ),
                    child: const Center(
                      //กำหนดให้คำว่า ติดตาม อยู่ตรงกลาง
                      child: Text(
                        "ติดตาม",
                        style: TextStyle(
                          fontSize: 16, //กำหนดขนาด
                          fontWeight: FontWeight.bold, //ตัวหนา
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15), //กำหนดช่องว่างระหว่างปุ่ม
                  // ปุ่มแชร์
                  Container(
                    width: 45,
                    height: 45, //กำหนดขนาด
                    decoration: BoxDecoration(
                      color: Colors.pink[600], //ใส่สี
                      borderRadius: BorderRadius.circular(8), //กำหนดความมน
                    ),
                    child: const Icon(Icons.share), //ใส่ไอคอนปุ่ม
                  ),
                ],
              ),

              const SizedBox(height: 20),

              //  ส่วนรูปโพสต์
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18.0,
                ), //ใส่ระยะห่างซ้ายขวา
                child: Row(
                  //ใส่รูปภาพทั้งสองรูปให้อยู่ในแนวนอน
                  children: [
                    Expanded(
                      //ทำให้รูปขายเต็มตามพื้นที่ที่มีอยู่และทำให้ทั้งสองรูปมีขนาดเท่ากันอัตโนมัติ
                      child: ClipRRect(
                        //ทำให้ขอบรูปโค้งมน
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          //เอารูปมาจากในอิตเตอร์เน็ต
                          "https://i.pinimg.com/736x/a0/2c/a0/a02ca0e9ef56ef05a1098f7ff953a2f2.jpg",
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10), //เพิ่มช่องว่างระหว่างรูป
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTSK4miwFF4NI0KXJYr-f0A7fNR2-3aLF3B6A&s",
                          width: 150,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
