import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Sistema de tokens y temas de autor para OrbitHabit.
/// Inspirado en Neo-Bento con rigor técnico suizo (Swiss Grid).
class AppTheme {
  AppTheme._();

  /// Ancho máximo adaptativo: ocupa el 100% en móviles (<600dp) y escala
  /// con aire editorial en tablets (>=600dp) sin perder la estructura Swiss Grid.
  static double responsiveMaxWidth(
    BuildContext context, {
    double tabletMax = 760.0,
  }) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < 600) return double.infinity;
    return math.min(width * 0.90, tabletMax);
  }

  // ==========================================
  // PALETA CROMÁTICA EXACTA
  // ==========================================

  // Modo Oscuro (Obsidiana)
  static const Color obsidianCanvas = Color(0xFF09090B);
  static const Color obsidianSurface = Color(0xFF121215);
  static const Color obsidianSurfaceElevated = Color(0xFF18181C);
  static const Color obsidianBorder = Color(0x14FFFFFF); // rgba(255, 255, 255, 0.08)
  static const Color obsidianBorderHover = Color(0x28FFFFFF); // rgba(255, 255, 255, 0.16)
  static const Color obsidianTextPrimary = Color(0xFFF4F4F5);
  static const Color obsidianTextSecondary = Color(0xFF71717A);
  static const Color obsidianTextMuted = Color(0xFF52525B);

  // Modo Claro (Hueso / Papel Suizo de Alta Legibilidad)
  static const Color boneCanvas = Color(0xFFF7F7F8);
  static const Color boneSurface = Color(0xFFFFFFFF);
  static const Color boneSurfaceElevated = Color(0xFFF0F1F3);
  static const Color boneBorder = Color(0xFFE2E4E8);
  static const Color boneBorderHover = Color(0xFFCBD0D6);
  static const Color boneTextPrimary = Color(0xFF09090B); // Negro carbón de máximo contraste
  static const Color boneTextSecondary = Color(0xFF4B5563); // Gris 600 nítido y legible
  static const Color boneTextMuted = Color(0xFF6B7280); // Gris 500

  // Modo Oscuro Armonioso (Noche Salvia - Grafito + Salvia Suave)
  static const Color nordicCanvas = Color(0xFF0C0E10);
  static const Color nordicSurface = Color(0xFF131619);
  static const Color nordicSurfaceElevated = Color(0xFF1A1E22);
  static const Color nordicBorder = Color(0x16FFFFFF);
  static const Color accentNordicSage = Color(0xFF8AB8AA); // Salvia Nórdica Armoniosa (Oscuro)

  // Acento Único (Fósforo en Obsidiana / Salvia en Noche Salvia / Cobalto Suizo en Claro)
  static const Color accentPhosphor = Color(0xFFD4FF00); // Verde Citrón Ácido (Oscuro)
  static const Color accentPhosphorDim = Color(0x1FD4FF00); // 12% opacidad
  static const Color accentPhosphorGlow = Color(0x40D4FF00); // 25% opacidad
  static const Color accentCobalt = Color(0xFF0052FF); // Azul Cobalto de alto contraste (Claro)

  /// Modo de tema activo sincronizado desde [OrbitHabitApp] para resolver el acento dinámico.
  static String activeThemeMode = 'dark';

  /// Devuelve el color de acento ideal según el tema activo:
  /// - Modo claro ('light'): Azul Cobalto de alta gama (#0052FF).
  /// - Modo oscuro armonioso ('nordic'): Salvia Nórdica (#8AB8AA) sobre grafito profundo.
  /// - Modo oscuro estándar ('dark'): Fósforo Citrón eléctrico (#D4FF00) sobre obsidiana.
  static Color dynamicAccent(bool isDark) {
    if (!isDark) return accentCobalt;
    return activeThemeMode == 'nordic' ? accentNordicSage : accentPhosphor;
  }

  // Acentos Semánticos Suizos
  static const Color errorRed = Color(0xFFFF453A);
  static const Color successGreen = Color(0xFF32D74B);

  // ==========================================
  // GEOMETRÍA Y BORDES
  // ==========================================
  static const double borderPrecision = 1.0;
  static final BorderRadius radiusXs = BorderRadius.circular(4.0);
  static final BorderRadius radiusSm = BorderRadius.circular(6.0);
  static final BorderRadius radiusMd = BorderRadius.circular(8.0); // Estándar Bento
  static final BorderRadius radiusLg = BorderRadius.circular(12.0);

  // ==========================================
  // DECORACIONES BENTO (CERO SOMBRAS SUCIAS)
  // ==========================================
  static BoxDecoration bentoCard({
    bool isLight = false,
    Color? surfaceColor,
    Color? borderColor,
    BorderRadius? borderRadius,
  }) {
    return BoxDecoration(
      color: surfaceColor ?? (isLight ? boneSurface : obsidianSurface),
      borderRadius: borderRadius ?? radiusMd,
      border: Border.all(
        color: borderColor ?? (isLight ? boneBorder : obsidianBorder),
        width: borderPrecision,
      ),
    );
  }

  // ==========================================
  // TIPOGRAFÍAS DE PRECISIÓN (EDITORIAL & MONO)
  // ==========================================
  static TextStyle displayStyle({
    double fontSize = 24.0,
    FontWeight fontWeight = FontWeight.w600,
    Color? color,
    double letterSpacing = -0.5,
    double? height,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle bodyStyle({
    double fontSize = 14.0,
    FontWeight fontWeight = FontWeight.w400,
    Color? color,
    double letterSpacing = 0.0,
    double? height,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle monoStyle({
    double fontSize = 13.0,
    FontWeight fontWeight = FontWeight.w500,
    Color? color,
    double letterSpacing = 0.0,
    double? height,
  }) {
    return GoogleFonts.jetBrainsMono(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // ==========================================
  // CONSTRUCCIÓN THEMEDATA NATIVO FLUTTER
  // ==========================================
  static ThemeData buildDarkTheme({bool harmonious = false}) {
    final base = ThemeData.dark();
    final canvasCol = harmonious ? nordicCanvas : obsidianCanvas;
    final surfaceCol = harmonious ? nordicSurface : obsidianSurface;
    final borderCol = harmonious ? nordicBorder : obsidianBorder;
    final accentCol = harmonious ? accentNordicSage : accentPhosphor;

    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: displayStyle(fontSize: 32, fontWeight: FontWeight.w700, color: obsidianTextPrimary),
      displayMedium: displayStyle(fontSize: 26, fontWeight: FontWeight.w600, color: obsidianTextPrimary),
      displaySmall: displayStyle(fontSize: 20, fontWeight: FontWeight.w600, color: obsidianTextPrimary),
      headlineMedium: displayStyle(fontSize: 18, fontWeight: FontWeight.w600, color: obsidianTextPrimary),
      bodyLarge: bodyStyle(fontSize: 16, fontWeight: FontWeight.w400, color: obsidianTextPrimary),
      bodyMedium: bodyStyle(fontSize: 14, fontWeight: FontWeight.w400, color: obsidianTextSecondary),
      bodySmall: bodyStyle(fontSize: 12, fontWeight: FontWeight.w400, color: obsidianTextMuted),
      labelLarge: monoStyle(fontSize: 13, fontWeight: FontWeight.w600, color: obsidianTextPrimary),
      labelMedium: monoStyle(fontSize: 11, fontWeight: FontWeight.w500, color: obsidianTextSecondary),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: canvasCol,
      canvasColor: canvasCol,
      cardColor: surfaceCol,
      dividerColor: borderCol,
      colorScheme: ColorScheme.dark(
        surface: surfaceCol,
        primary: accentCol,
        secondary: accentCol,
        error: errorRed,
        outline: borderCol,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: obsidianTextPrimary, size: 20),
        titleTextStyle: TextStyle(
          color: obsidianTextPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static ThemeData buildNordicDarkTheme() => buildDarkTheme(harmonious: true);

  static ThemeData buildLightTheme() {
    final base = ThemeData.light();
    final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
      displayLarge: displayStyle(fontSize: 32, fontWeight: FontWeight.w700, color: boneTextPrimary),
      displayMedium: displayStyle(fontSize: 26, fontWeight: FontWeight.w600, color: boneTextPrimary),
      displaySmall: displayStyle(fontSize: 20, fontWeight: FontWeight.w600, color: boneTextPrimary),
      headlineMedium: displayStyle(fontSize: 18, fontWeight: FontWeight.w600, color: boneTextPrimary),
      bodyLarge: bodyStyle(fontSize: 16, fontWeight: FontWeight.w400, color: boneTextPrimary),
      bodyMedium: bodyStyle(fontSize: 14, fontWeight: FontWeight.w400, color: boneTextSecondary),
      bodySmall: bodyStyle(fontSize: 12, fontWeight: FontWeight.w400, color: boneTextMuted),
      labelLarge: monoStyle(fontSize: 13, fontWeight: FontWeight.w600, color: boneTextPrimary),
      labelMedium: monoStyle(fontSize: 11, fontWeight: FontWeight.w500, color: boneTextSecondary),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: boneCanvas,
      canvasColor: boneCanvas,
      cardColor: boneSurface,
      dividerColor: boneBorder,
      colorScheme: const ColorScheme.light(
        surface: boneSurface,
        primary: boneTextPrimary,
        secondary: accentCobalt,
        error: errorRed,
        outline: boneBorder,
      ),
      textTheme: textTheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: boneTextPrimary, size: 20),
        titleTextStyle: TextStyle(
          color: boneTextPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
