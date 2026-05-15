import 'package:flutter/foundation.dart';

import '../database/db_helper.dart';
import '../models/note.dart';

class NoteProvider extends ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;
  List<Note> _notes = [];

  List<Note> get notes => _notes;

  Future<void> loadNotes() async {
    _notes = await _databaseHelper.readAll();
    notifyListeners();
  }

  Future<void> addNote(Note note) async {
    await _databaseHelper.create(note);
    await loadNotes();
  }

  Future<void> updateNote(Note note) async {
    await _databaseHelper.update(note);
    await loadNotes();
  }

  Future<void> deleteNote(int id) async {
    await _databaseHelper.delete(id);
    await loadNotes();
  }
}
