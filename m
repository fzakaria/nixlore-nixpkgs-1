From: "Yury Shvedov" <yury.shvedov@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yandex-music: 5.18.2 -> 5.23.2
Date: Mon, 21 Oct 2024 17:09:24 +0000
Message-ID: <350288.patch.498a93a6307a@nixpkgs.nixlore.dev>
In-Reply-To: <350288@nixpkgs.nixlore.dev>
References: <350288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350288/commits/498a93a6307a8e99c607f01e1460c41d8f5496ab
X-GitHub-Login: ein-shved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: If1c5bc6da1000734c18f6238ae6896a63a9652c5
---
 pkgs/by-name/ya/yandex-music/info.json    |  7 -------
 pkgs/by-name/ya/yandex-music/package.nix  |  4 ++--
 pkgs/by-name/ya/yandex-music/ym_info.json | 16 ++++------------
 3 files changed, 6 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yandex-music/info.json

diff --git a/pkgs/by-name/ya/yandex-music/info.json b/pkgs/by-name/ya/yandex-music/info.json
deleted file mode 100644
index 0223a0ae3ad3..000000000000
--- a/pkgs/by-name/ya/yandex-music/info.json
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  "branch": "master",
-  "commit_hash": "d446a98850abccfe28a78363c96468a2a8109cfc",
-  "commit_message": "Update packages",
-  "date": "2024-09-22",
-  "tag": "v5.18.2"
-}
diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
index c4efb316235f..3e9e70770c33 100644
--- a/pkgs/by-name/ya/yandex-music/package.nix
+++ b/pkgs/by-name/ya/yandex-music/package.nix
@@ -14,13 +14,13 @@
 }:
 stdenvNoCC.mkDerivation rec {
   pname = "yandex-music";
-  version = "5.18.2";
+  version = "5.23.2";
 
   src = fetchFromGitHub {
     owner = "cucumber-sp";
     repo = "yandex-music-linux";
     rev = "v${version}";
-    hash = "sha256-y+T2ckrnhrOiiPKBUlnvDb4FwrIfbaIXwVi16AoX/bQ=";
+    hash = "sha256-nhy4D2PgTMsQOs8hPY39Z+I+Tldgf1ASZbatfxWqNTw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ya/yandex-music/ym_info.json b/pkgs/by-name/ya/yandex-music/ym_info.json
index cba72691edb9..dd5ec7436833 100644
--- a/pkgs/by-name/ya/yandex-music/ym_info.json
+++ b/pkgs/by-name/ya/yandex-music/ym_info.json
@@ -1,14 +1,6 @@
 {
-  "ym": {
-    "version": "5.18.2",
-    "exe_name": "Yandex_Music_x64_5.18.2.exe",
-    "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.18.2.exe",
-    "exe_sha256": "a513eb6aa4bd05bae8503f5578a8e91d778794ffe4eb3a450040903570106941"
-  },
-  "electron": {
-    "version": "29.4.6",
-    "x64": "https://github.com/electron/electron/releases/download/v29.4.6/electron-v29.4.6-linux-x64.zip",
-    "armv7l": "https://github.com/electron/electron/releases/download/v29.4.6/electron-v29.4.6-linux-armv7l.zip",
-    "arm64": "https://github.com/electron/electron/releases/download/v29.4.6/electron-v29.4.6-linux-arm64.zip"
-  }
+  "version": "5.23.2",
+  "exe_name": "Yandex_Music_x64_5.23.2.exe",
+  "exe_link": "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_x64_5.23.2.exe",
+  "exe_hash": "sha256-PhXmUGV9+9zfRZufw3FVvpPGqVLAB51lrz7KJovm+C8="
 }
