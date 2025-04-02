From: "tanya1866" <tanya1866@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkvtoolnix: 87.0 -> 91.0
Date: Wed, 02 Apr 2025 16:08:22 +0000
Message-ID: <395529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395529
X-GitHub-Login: tanya1866
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update mkvtoolnix from 87.0 to 91.0
- Switch source URL to Codeberg (upstream moved)
- Update hash for new release
- Remove unused libiconv dependency
- Use Qt6 components (qt6.qtbase/qtmultimedia)
- Add nix-update-script
- Fix meta attributes
- Move to pkgs/by-name

Closes #395490
Maintainers: @codyopel @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/395529
base-commit: da2ffa9f0c1e2672927863b291fc5aed0bb260b5
