class ProductDAO {
  final String id;
  final String name;
  final double price;
  final String imageUrl;
  final int? stock;
  final bool? available;

  ProductDAO({
    required this.id,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.stock,
    this.available,
  });

  factory ProductDAO.fromMap(Map<String, dynamic> map) {
    return ProductDAO(
      id: map['id'] as String,
      name: map['name'] as String,
      price: (map['price'] as num).toDouble(),
      imageUrl: map['imageUrl'] as String,
      stock: map['stock'] != null ? map['stock'] as int : null,
      available: map['available'] != null ? map['available'] as bool : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      if (stock != null) 'stock': stock,
      if (available != null) 'available': available,
    };
  }
}
