import 'package:cloud_firestore/cloud_firestore.dart';

// Kita buat Model objek untuk data dari Firestore
class Item {
  final String id;
  final String name;
  final int point;

  // Constructor
  Item({
    required this.id,
    required this.name,
    required this.point
  });

  // Factory constructor untuk mengkonversi DocumentSnapshot menjadi objek Item
  factory Item.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw StateError('Data dokumen kosong!');
    }

    return Item(
      id: doc.id,
      name: data['name'] as String? ?? "No Name",
      point: (data['point'] as num?)?.toInt() ?? 0,
    );
  }
}

class FirestoreService {
  // Instance Firestore
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ====================================================================
  // METHOD READ (STREAM)
  // ====================================================================
  Stream<List<Item>> getItems() {
    return _db.collection('user_items')
        .snapshots()
        .map((snapshots) =>
        snapshots.docs.map((doc) => Item.fromFirestore(doc)).toList());
  }

  // ====================================================================
  // METHOD CREATE
  // ====================================================================
  Future<DocumentReference<Map<String, dynamic>>> addItem(String name, int point) {
    return _db.collection('user_items').add({
      'name': name,
      'point': point,
    });
  }

  // ====================================================================
  // METHOD UPDATE
  // ====================================================================
  Future<void> updateItem(String id, String name, int point) {
    return _db.collection('user_items').doc(id).update({
      'name': name,
      'point': point,
    });
  }

  // ====================================================================
  // METHOD DELETE
  // ====================================================================
  Future<void> deleteItem(String id) {
    return _db.collection('user_items').doc(id).delete();
  }
}
