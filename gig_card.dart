import 'package:flutter/material.dart';

class GigCard extends StatelessWidget {
  final String imageAsset;
  final String userName;
  final String gigTitle;
  final String rating;
  final String price;

  const GigCard({
    required this.imageAsset,
    required this.userName,
    required this.gigTitle,
    required this.rating,
    required this.price,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Replace with actual image assets
          Container(
            height: 120,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black12,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              image: DecorationImage(
                image: AssetImage(imageAsset),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.black12,
                  child: Icon(Icons.person, color: Colors.black38),
                ),
                const SizedBox(width: 8),
                Text(
                  userName,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.verified, size: 16, color: Colors.blue),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              gigTitle,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.black,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.black26, size: 16),
                const SizedBox(width: 4),
                Text(
                  rating,
                  style: const TextStyle(color: Colors.black54),
                ),
                const Spacer(),
                Text(
                  'STARTING AT',
                  style: const TextStyle(fontSize: 11, color: Colors.black54),
                ),
                const SizedBox(width: 4),
                Text(
                  '\$$price',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
