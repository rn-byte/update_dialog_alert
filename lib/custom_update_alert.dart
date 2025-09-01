import 'package:flutter/material.dart';
import 'package:upgrader/upgrader.dart';

/// Use this instead of `UpgradeAlert` to get a custom dialog.
class PlayStoreUpgradeAlert extends UpgradeAlert {
  PlayStoreUpgradeAlert({
    super.key,
    super.child,
    super.upgrader,
    super.barrierDismissible = false,
    super.onIgnore,
    super.onLater,
    super.onUpdate,
    super.showIgnore = false,
    super.showLater = true,
    super.showReleaseNotes = true,
    super.navigatorKey,
    super.cupertinoButtonTextStyle,
    super.dialogStyle,
    super.shouldPopScope,
  });

  @override
  UpgradeAlertState createState() => _PlayStoreUpgradeAlertState();
}

class _PlayStoreUpgradeAlertState extends UpgradeAlertState {
  @override
  void showTheDialog({
    Key? key,
    required BuildContext context,
    required String? title,
    required String message,
    required String? releaseNotes,
    required bool barrierDismissible,
    required UpgraderMessages messages,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => _PlayStoreStyleDialog(
        title: title ?? messages.message(UpgraderMessage.title)!,
        message: message,
        releaseNotes: releaseNotes,
        onUpdate: () => onUserUpdated(context, true),
        onLater: () => onUserLater(context, true),
        onIgnore: () => onUserIgnored(context, true),
      ),
    );
  }
}

class _PlayStoreStyleDialog extends StatelessWidget {
  final String title;
  final String message;
  final String? releaseNotes;
  final VoidCallback onUpdate;
  final VoidCallback onLater;
  final VoidCallback? onIgnore;

  const _PlayStoreStyleDialog({
    required this.title,
    required this.message,
    required this.releaseNotes,
    required this.onUpdate,
    required this.onLater,
    this.onIgnore,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: AlignmentDirectional.bottomStart,
      insetPadding: const EdgeInsets.all(0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset('assets/google-play.png', width: 20, height: 20),
                //const Icon(Icons.play), // replace with your app icon
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Google Play',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                if (onIgnore != null)
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onIgnore,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Update Available',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'To use this app, you need to update to the latest version.You can update now from the Google Play Store.',
            ),
            if (releaseNotes != null) ...[
              const SizedBox(height: 12),
              Text(
                "What's new",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(releaseNotes!),
            ],
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: OutlinedButton(
                    onPressed: onLater,
                    child: Text(
                      'Learn more',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.4,
                  child: FilledButton(
                    onPressed: onUpdate,
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Color.fromARGB(144, 84, 200, 250),
                      ),
                    ),
                    child: const Text(
                      'Update',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
