import 'package:flutter/widgets.dart';
import 'package:portafolio/config/localization/arb/app_localizations.dart';



extension AppLocalization on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
