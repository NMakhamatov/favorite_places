import 'package:favorite_places/models/place.dart';
import 'package:flutter/material.dart';

class PlaceGridItem extends StatelessWidget {

  const PlaceGridItem({
    super.key,
    required this.title,
  });

  final String title;

  void _onTapOpen(BuildContext context) {
    Navigator.of(context).push<Place>(MaterialPageRoute(builder: (ctx) => Center(
        child: Text(
          title,
          ),
      ),));
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => {
        _onTapOpen(context),
      },

      child: Center(
        child: Text(
          title,
          ),
      ),

    );
  }
}