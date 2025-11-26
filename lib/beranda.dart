import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Classroom",
      theme: ThemeData.dark(),
      home: const BerandaClassroom(),
    );
  }
}

class BerandaClassroom extends StatelessWidget {
  const BerandaClassroom({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text(
        'Google Classroom',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      elevation: 0,
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: CircleAvatar(
            backgroundColor: Colors.grey[800],
            // child: const Text('T', style: TextStyle(color: Colors.white)),
            backgroundImage: AssetImage('assets/Waguri.jpg'),
          ),
        ),
        const IconButton(
          icon: Icon(Icons.more_vert),
          onPressed: null,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
//   const CustomAppBar({super.key});

//   @override
//   State<CustomAppBar> createState() => _CustomAppBarState();

//   @override
//   Size get preferredSize => const Size.fromHeight(kToolbarHeight);
// }

// class _CustomAppBarState extends State<CustomAppBar> {
//   String _appBarTitle = 'Google Classroom';
//   int _refreshCount = 0;

//   void _updateTitle() {
//     setState(() {
//       _refreshCount++;
//       _appBarTitle = 'Kelas Diperbarui ($_refreshCount)';
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AppBar(
//       title: Text(
//         _appBarTitle,
//         style: const TextStyle(fontWeight: FontWeight.bold),
//       ),
//       elevation: 0,
//       actions: <Widget>[
//         // Tombol Refresh yang memicu perubahan state
//         IconButton(
//           icon: const Icon(Icons.refresh),
//           onPressed: _updateTitle,
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: CircleAvatar(
//             backgroundColor: Colors.grey[800],
//             child: const Text('T', style: TextStyle(color: Colors.white)),
//           ),
//         ),
//         const IconButton(
//           icon: Icon(Icons.more_vert),
//           onPressed: null,
//         ),
//       ],
//     );
//   }
// }