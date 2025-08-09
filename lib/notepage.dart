import 'package:db_basic/note.dart';
import 'package:db_basic/note_db.dart';
import 'package:flutter/material.dart';

class NotePage extends StatefulWidget {
  const NotePage({super.key});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {

  final notesDatabase = NoteDatabase();
  final noteController = TextEditingController();

  void addNewNote() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Create New Note'),
        content: TextField(
          controller: noteController,
        ),
        actions: [
          //cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            }, 
            child: Text('Cancel'),
          ),

          //save in db
          TextButton(
            onPressed: () {
              final newNote = Note(content: noteController.text);
              notesDatabase.createNote(newNote);
              Navigator.pop(context);
              noteController.clear();
            },
            child: Text('Save'),
          ),
        ],
      ),
    );
  }


  void updateNote(Note note) {
    noteController.text = note.content;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Update Note'),
        content: TextField(
          controller: noteController,
        ),
        actions: [
          //cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            }, 
            child: Text('Cancel'),
          ),

          //save in db
          TextButton(
            onPressed: () {
              notesDatabase.updateNote(note, noteController.text);
              Navigator.pop(context);
              noteController.clear();
            },
            child: Text('Save'),
          ),
        ],
      ),
    );

  }


  void deleteNote(Note note) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Note'),
        actions: [
          //cancel
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              noteController.clear();
            }, 
            child: Text('Cancel'),
          ),

          //save in db
          TextButton(
            onPressed: () {
              notesDatabase.deleteNote(note);
              Navigator.pop(context);
              noteController.clear();
            },
            child: Text('Delete Now'),
          ),
        ],
      ),
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(
          child: Text(
            'Notes',
          ),
        ),
        backgroundColor: Colors.white,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: addNewNote,
        child: Icon(Icons.add),
      ),

      body: StreamBuilder(
        stream: notesDatabase.stream,
        builder: (context, snapshot) {
          if(!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator(),);
          }

          final notes = snapshot.data;

          return ListView.builder(
            itemCount: notes!.length,
            itemBuilder: (context, index){
              final note = notes[index];
              return ListTile(
                title: Text(note.content),
                trailing: SizedBox(
                  width: 130,
                  child: Row(
                    children: [
                      TextButton(
                        onPressed: () => updateNote(note), 
                        child: Icon(Icons.edit),
                      ),
                      TextButton(
                        onPressed: () => deleteNote(note), 
                        child: Icon(Icons.delete),
                      ),
                    
                    ],
                  ),
                ),
              );
            }
          );
        }
      ),
    );
  }
}




