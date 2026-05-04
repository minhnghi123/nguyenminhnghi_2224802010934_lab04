import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CrudServices {
  static final CollectionReference _contactsRef =
      FirebaseFirestore.instance.collection('contacts');

  static String get _uid => FirebaseAuth.instance.currentUser!.uid;

  static Stream<QuerySnapshot> getContacts() {
    return _contactsRef
        .where('userId', isEqualTo: _uid)
        .snapshots();
  }

  static Future<void> addContact({
    required String name,
    required String phone,
    required String email,
    String address = '',
  }) async {
    await _contactsRef.add({
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'userId': _uid,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<void> updateContact({
    required String docId,
    required String name,
    required String phone,
    required String email,
    String address = '',
  }) async {
    await _contactsRef.doc(docId).update({
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
    });
  }

  static Future<void> deleteContact(String docId) async {
    await _contactsRef.doc(docId).delete();
  }
}
