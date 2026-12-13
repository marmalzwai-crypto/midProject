class Jewel {
  final String title;
  final double price;
  final String image;

  Jewel({required this.title, required this.price, required this.image});

  factory Jewel.fromJson(Map<String, dynamic> json) {
    return Jewel(
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      image: json['image'],
    );
  }
}