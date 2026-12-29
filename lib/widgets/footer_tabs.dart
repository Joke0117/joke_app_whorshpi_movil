import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class FooterTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;

  const FooterTabs({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  static const _tabs = [
    (Icons.library_music, Icons.library_music_outlined),
    (Icons.headphones, Icons.headphones_outlined),
    (Icons.queue_music, Icons.queue_music_rounded),
    (Icons.info, Icons.info_outline),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;
    // En iOS replica el footer de Instagram: barra de 60 pt y márgenes de 22
    final isIOS = defaultTargetPlatform == TargetPlatform.iOS;
    final sideMargin = isIOS ? 22.0 : 24.0;
    final barHeight = isIOS ? 60.0 : 64.0;
    final iconSize = isIOS ? 24.0 : 26.0;
    final tabPadH = isIOS ? 27.0 : 16.0;
    final tabPadV = isIOS ? 12.0 : 8.0;
    final tabMarginV = isIOS ? 6.0 : 8.0;

    return Container(
      color: Colors.transparent,
      padding: EdgeInsets.only(
        left: sideMargin,
        right: sideMargin,
        // más espacio inferior → lo baja un poco respecto al borde
        bottom: bottomPad > 0 ? bottomPad + 14 : 22,
        top: 10,  // un poco más de espacio superior
      ),
      child: Container(
        // Un poco más grueso: vertical padding de 14 en lugar de 10
        height: barHeight,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(40),
          border: Border.all(
            color: Colors.white.withOpacity(0.15),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        // Fila fija de iconos
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(_tabs.length, (index) {
            final (iconSelected, iconUnselected) = _tabs[index];
            final bool isSelected = selectedIndex == index;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => onTabSelected(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                padding: EdgeInsets.symmetric(horizontal: tabPadH, vertical: tabPadV),
                margin: EdgeInsets.symmetric(vertical: tabMarginV),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withOpacity(0.12)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Icon(
                    isSelected ? iconSelected : iconUnselected,
                    color: isSelected ? Colors.white : Colors.white38,
                    size: iconSize,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
