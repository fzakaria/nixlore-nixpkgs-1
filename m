From: "rczb" <rc-zb@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatbox-community: init at 1.12.3
Date: Sun, 11 May 2025 10:27:46 +0000
Message-ID: <406135.patch.566623d16f11@nixpkgs.nixlore.dev>
In-Reply-To: <406135@nixpkgs.nixlore.dev>
References: <406135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406135/commits/566623d16f11e8d79826999dd34bfcfc11aba562
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ch/chatbox-community/manifest.json        |     6 +
 .../ch/chatbox-community/package-lock.json    | 31556 ++++++++++++++++
 pkgs/by-name/ch/chatbox-community/package.nix |   136 +
 .../patches/correct-resources-path.patch      |    13 +
 pkgs/by-name/ch/chatbox-community/update.py   |    73 +
 5 files changed, 31784 insertions(+)
 create mode 100644 pkgs/by-name/ch/chatbox-community/manifest.json
 create mode 100644 pkgs/by-name/ch/chatbox-community/package-lock.json
 create mode 100644 pkgs/by-name/ch/chatbox-community/package.nix
 create mode 100644 pkgs/by-name/ch/chatbox-community/patches/correct-resources-path.patch
 create mode 100755 pkgs/by-name/ch/chatbox-community/update.py

[nixlore: this patch is 1204059 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ch/chatbox-community/manifest.json b/pkgs/by-name/ch/chatbox-community/manifest.json
diff --git a/pkgs/by-name/ch/chatbox-community/package-lock.json b/pkgs/by-name/ch/chatbox-community/package-lock.json
diff --git a/pkgs/by-name/ch/chatbox-community/package.nix b/pkgs/by-name/ch/chatbox-community/package.nix
diff --git a/pkgs/by-name/ch/chatbox-community/patches/correct-resources-path.patch b/pkgs/by-name/ch/chatbox-community/patches/correct-resources-path.patch
diff --git a/pkgs/by-name/ch/chatbox-community/update.py b/pkgs/by-name/ch/chatbox-community/update.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/566623d16f11e8d79826999dd34bfcfc11aba562.patch
