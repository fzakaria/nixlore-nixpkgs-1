From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.qtbase: remove unused pcre dependency
Date: Sun, 27 Apr 2025 14:40:00 +0000
Message-ID: <402306.patch.b4e17037fa89@nixpkgs.nixlore.dev>
In-Reply-To: <402306@nixpkgs.nixlore.dev>
References: <402306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402306/commits/b4e17037fa8999e358631f0297eefedea48fd715
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 9329008e29a6..78dc0801dd9a 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -51,7 +51,6 @@
   libxml2,
   libxslt,
   openssl,
-  pcre,
   pcre2,
   sqlite,
   udev,
@@ -82,7 +81,6 @@
   libinput,
   # options
   qttranslations ? null,
-  fetchpatch,
 }:
 
 let
@@ -110,7 +108,6 @@ stdenv.mkDerivation rec {
       libjpeg
       libpng
       pcre2
-      pcre
       zstd
       libb2
       md4c
