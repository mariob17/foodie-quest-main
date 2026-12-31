import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:foodie_quest/models/food_photo.dart';
import 'package:foodie_quest/models/recipe.dart';
import 'package:foodie_quest/providers/photo_provider.dart';
import 'package:foodie_quest/providers/recipe_provider.dart';
import 'package:foodie_quest/screens/recipe_detail_screen.dart';
import 'package:foodie_quest/screens/upload_photo_screen.dart';
import 'package:foodie_quest/utils/date_helper.dart';

void main() {
  test('Recipe.fromJson parses instructions column properly', () {
    final recipe = Recipe.fromJson({
      'id': 1,
      'title': 'Nasi Goreng Spesial',
      'description': 'Indonesian fried rice.',
      'ingredients': 'Rice, Egg',
      'instructions': '1. Fry garlic.',
      'image_url': 'https://example.com/nasi.jpg',
      'rating': 4.8,
    });

    expect(recipe.id, 1);
    expect(recipe.title, 'Nasi Goreng Spesial');
    expect(recipe.instructions, '1. Fry garlic.');
    expect(recipe.imageUrl, 'https://example.com/nasi.jpg');
    expect(recipe.rating, 4.8);
  });

  test('FoodPhoto.fromJson parses image_url column properly', () {
    final photo = FoodPhoto.fromJson({
      'id': 10,
      'image_url': 'https://example.com/photo.jpg',
      'caption': 'Yummy',
      'created_at': '2026-01-05T10:30:00Z',
    });

    expect(photo.id, 10);
    expect(photo.imageUrl, 'https://example.com/photo.jpg');
    expect(photo.caption, 'Yummy');
  });

  test('DateHelper.formatFull uses month (MM), not minutes (mm)', () {
    final date = DateTime(2026, 3, 15, 9, 42);
    expect(DateHelper.formatFull(date), '2026-03-15');
  });

  test('RecipeProvider.toggleFavorite notifies listeners', () {
    final provider = RecipeProvider();
    var notifiedCount = 0;
    provider.addListener(() => notifiedCount++);

    expect(provider.isFavorite(1), isFalse);
    provider.toggleFavorite(1);
    expect(provider.isFavorite(1), isTrue);
    expect(notifiedCount, 1);

    provider.toggleFavorite(1);
    expect(provider.isFavorite(1), isFalse);
    expect(notifiedCount, 2);
  });

  testWidgets('RecipeDetailScreen toggles favorite and handles share safely',
      (WidgetTester tester) async {
    final recipe = Recipe(
      id: 1,
      title: 'Avocado Toast',
      description: 'Simple breakfast.',
      ingredients: 'Bread, Avocado',
      instructions: 'Toast and spread.',
      imageUrl: '',
      rating: 4.2,
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => RecipeProvider(),
        child: MaterialApp(home: RecipeDetailScreen(recipe: recipe)),
      ),
    );

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byIcon(Icons.share));
    await tester.pump();
    expect(find.text('Share: Avocado Toast'), findsOneWidget);
  });

  testWidgets('UploadPhotoScreen disables Upload button when no image selected',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => PhotoProvider(),
        child: const MaterialApp(home: UploadPhotoScreen()),
      ),
    );

    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
  });
}
