From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prusa-slicer: fix gcode viewer association with *.bgcode
Date: Wed, 12 Feb 2025 11:14:38 +0000
Message-ID: <381430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381430
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment .bgcode files are not recognized or associated with the gcode viewer.
Fix by adding a new mime type and patch the desktop file to use it.

https://github.com/prusa3d/PrusaSlicer/issues/14122

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested: KDE recognizes the new file type and opens the gcode viewer without further configuration
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/381430
base-commit: 383f6e288dfcd0aaf1f9d4f089e484417c20dbd8
