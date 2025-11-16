import 'package:flutter/material.dart';
import 'package:o3d/o3d.dart';
import 'package:ui_3d/inverted_circle_clipper.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  O3DController o3dController = O3DController();
  PageController mainPageController = PageController();
  PageController textsPageController = PageController();
  int page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Modelo 3d'),
      ),
      backgroundColor: Colors.blue.shade50,
      body: Stack(
        children: [
          O3D(
            //src: 'assets/models/miss_galaxy.glb',
            //src: 'assets/models/caballo_hermes_animado.glb',
            src: 'assets/luoli_run.glb',
            controller: o3dController,
            ar: false,
            autoPlay: true,
            autoRotate: false,
            cameraControls: false,
            cameraTarget: CameraTarget(-15, 80, 0),
            cameraOrbit: CameraOrbit(0, 90, 200),
          ),

          PageView(
            controller: mainPageController,
            children: [
              const Center(),
              const Center(),
              ClipPath(
                clipper: InvertedCircleClipper(),
                child: Container(
                  color: Colors.white,
                ),
              ),
            ],
          ),

          Container(
            width: 100,
            height: double.infinity,
            margin: const EdgeInsets.all(12),
            child: PageView(
              controller: textsPageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.fitWidth,
                        child: Text('Daily goals'),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text('87'),
                            ),
                          ),
                          Transform.translate(
                            offset: Offset(0, 20),
                            child: Text('%')
                          )
                        ],
                      ),
                    ),

                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Icon(Icons.local_fire_department_outlined, color: Colors.red),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('1,840'),
                              Text('calories', style: TextStyle(fontSize: 12, color: Colors.grey))
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Icon(Icons.do_not_step, color: Colors.purple),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('3,480'),
                              Text('steps', style: TextStyle(fontSize: 12, color: Colors.grey))
                            ],
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Icon(Icons.hourglass_bottom, color: Colors.lightBlueAccent),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('6.5'),
                              Text('hours', style: TextStyle(fontSize: 12, color: Colors.grey))
                            ],
                          ),
                        )
                      ],
                    ),
  
                  ],
                ),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.fitWidth,
                        child: Text('Journal'),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        children: [
                          Transform.translate(
                            offset: Offset(0, 20),
                            child: Text('<')
                          ),
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.fitWidth,
                              child: Text('12'),
                            ),
                          )
                          
                        ],
                      ),
                    ),
                    const Text('July 2025', style: TextStyle(fontSize: 12, color: Colors.grey))
                  ],
                ),
                Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.fitWidth,
                        child: Text('Profile'),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: 
                        FittedBox(
                          fit: BoxFit.fitWidth,
                          child: Text('Dis'),
                        ) 
                    ),
                    const Text('9 years old', style: TextStyle(fontSize: 12, color: Colors.grey))
                  ]
                ),
              ],
            ),
          )
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: page,
        onTap: (page) {
          mainPageController.animateToPage(page, duration: Duration(milliseconds: 500), curve: Curves.ease);
          textsPageController.animateToPage(page, duration: Duration(milliseconds: 500), curve: Curves.ease);

          if(page == 0) {
            o3dController.cameraTarget(-15, 80, 0);
            o3dController.cameraOrbit(0, 90, 75);
          } else if (page == 1) {
            o3dController.cameraTarget(0, 80, 0);
            o3dController.cameraOrbit(-90, 90, 75);
          } else if (page == 2) {
            o3dController.cameraTarget(0, 130, 0);
            o3dController.cameraOrbit(0, 90, -3);
          } 

          setState(() {
            this.page = page;
          });
        },

        showUnselectedLabels: false,
        showSelectedLabels: false,
        
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.analytics_outlined),
            label: 'home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.timer_outlined),
            label: 'home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline),
            label: 'home',
          ),
        ]
      ),
    );
  }
}
