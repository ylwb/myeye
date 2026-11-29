/// Extracts the bundled Debian rootfs tar.gz (in APK assets) so the ACP
/// sandbox can be provisioned entirely offline (no OCI pull / registry auth).
library;

import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

class AcpRootfsBundler {
  AcpRootfsBundler._();

  /// Extract `assets/acp/rootfs.tar.gz` once; idempotent. Returns its path.
  static Future<String> ensureExtracted() async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory('${base.path}/acp');
    dir.createSync(recursive: true);
    final f = File('${dir.path}/rootfs.tar.gz');
    if (!f.existsSync()) {
      final data = await rootBundle.load('assets/acp/rootfs.tar.gz');
      f.writeAsBytesSync(data.buffer.asUint8List());
    }
    return f.path;
  }
}
