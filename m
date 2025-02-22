From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] applet-window-buttons6: fix build with plasma 6.3
Date: Sat, 22 Feb 2025 12:50:25 +0000
Message-ID: <384233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384233
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build failure described in #382742.

This adds two pre-released patches that update the kdecorations dependency from v2 to v3, allowing it to be build against plasma v6.3 which was made the new default plasma version with #372458.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/384233
base-commit: 1a6a45512258adb14422b01652e05d1f851a79c6
