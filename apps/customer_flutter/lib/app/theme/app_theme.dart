import 'package:flutter/material.dart';

import 'brand_colors.dart';

abstract final class YaqootTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: YaqootColors.navy,
      brightness: Brightness.light,
      primary: YaqootColors.navy,
      secondary: YaqootColors.gold,
      surface: YaqootColors.cream,
      error: YaqootColors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: YaqootColors.ivory,
      fontFamily: 'Cairo',
      appBarTheme: const AppBarTheme(
        backgroundColor: YaqootColors.ivory,
        foregroundColor: YaqootColors.navy,
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),
      cardTheme: CardThemeData(
        color: YaqootColors.cream,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: YaqootColors.border),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: YaqootColors.border,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: YaqootColors.cream,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: YaqootColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: YaqootColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: YaqootColors.navy, width: 1.4),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: YaqootColors.navy,
          fontSize: 28,
          fontWeight: FontWeight.w700,
          height: 1.35,
        ),
        headlineMedium: TextStyle(
          color: YaqootColors.navy,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          height: 1.4,
        ),
        titleLarge: TextStyle(
          color: YaqootColors.navy,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(
          color: YaqootColors.textPrimary,
          fontSize: 15,
          height: 1.6,
        ),
        bodyMedium: TextStyle(
          color: YaqootColors.textSecondary,
          fontSize: 13,
          height: 1.55,
        ),
      ),
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
    );
  }
}
