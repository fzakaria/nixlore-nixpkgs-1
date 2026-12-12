From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2026-12-01 -> 0-unstable-2026-12-11
Date: Sat, 12 Dec 2026 08:45:19 +0000
Message-ID: <601196.patch.160351cd2626@nixpkgs.nixlore.dev>
In-Reply-To: <601196@nixpkgs.nixlore.dev>
References: <601196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601196/commits/160351cd2626db76cd4338e33355714eca0bcd08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame.nix b/pkgs/by-name/li/libretroPackages/cores/mame.nix
index 5e7f53614d34..45c4372a069b 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "cbcc82810e126c0fdb6fbae4ecef66bf71ff3dde";
-    hash = "sha256-x2vD7Yga92CTy7i2ERfJchj4HQAWldApbCHZdzQ+4Lw=";
+    rev = "b92ba3f8e9dbff96d7fcaa39b66e86ba99c0c938";
+    hash = "sha256-xILPjKuOlvX84b7wXvQp5joLXg46BB9yR6wPyOniSDU=";
     fetchSubmodules = true;
   };
 
