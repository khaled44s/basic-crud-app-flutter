import 'package:db_basic/notepage.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  await Supabase.initialize(
    url: "https://eegtlehozdetdgqvcflr.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVlZ3RsZWhvemRldGRncXZjZmxyIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3MTE1MzEsImV4cCI6MjA3MDI4NzUzMX0.U_2bQBzaQVPxOo6_QIGcrW9Ft2oxk06q4o1pIEGMVsA",
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotePage(),
    );
  }
}


