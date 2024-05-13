From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] web-eid-app: 2.4.0 -> 2.5.0
Date: Mon, 13 May 2024 11:07:29 +0000
Message-ID: <311321.patch.e6b50fe8bda8@nixpkgs.nixlore.dev>
In-Reply-To: <311321@nixpkgs.nixlore.dev>
References: <311321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311321/commits/e6b50fe8bda8e1b877e73423609221eac30f5b6f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Update build instructions
 - CZ and SK localization
 - Create gzip compressed packages
 - Add separate about command for about
 - deps(libelectronic-id): add Czech, update Latvian, remove legacy Lithuanian eID support
 - Fix plural forms
 - typofix
 - Fix plural CZ and SK forms
 - fix: restore the --parent-window option
 - Update minimum supported macOS version
 - Use official QT binaries
 - Build universal binaries
 - Enable dark theme
 - Fix REINER PinPad support
 - Cache dependencies
 - Updated Latvia cards support all hashes
---
 pkgs/tools/security/web-eid-app/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/web-eid-app/default.nix b/pkgs/tools/security/web-eid-app/default.nix
index 067963e1aaff..e2e09ed0146b 100644
--- a/pkgs/tools/security/web-eid-app/default.nix
+++ b/pkgs/tools/security/web-eid-app/default.nix
@@ -10,13 +10,13 @@
 
 mkDerivation rec {
   pname = "web-eid-app";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "web-eid";
     repo = "web-eid-app";
     rev = "v${version}";
-    sha256 = "sha256-xWwguxs/121BFF1zhb/HxS9b1vTwQRemhPKOfHEXVZQ=";
+    sha256 = "sha256-CaMf7cRhZ8K6YAUG38B+ijNOKaOmaACqNabNfHZGT68=";
     fetchSubmodules = true;
   };
 
