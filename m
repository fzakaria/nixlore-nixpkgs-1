From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparency: 2.0 -> 2.2
Date: Sun, 05 Jan 2025 23:16:08 +0000
Message-ID: <371288.patch.c716e43cf4f7@nixpkgs.nixlore.dev>
In-Reply-To: <371288@nixpkgs.nixlore.dev>
References: <371288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371288/commits/c716e43cf4f737357a08ba7661fabe81b0c24c95
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition, added andre4ik3 as maintainer and changed description to be more informative.
---
 pkgs/by-name/ap/apparency/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apparency/package.nix b/pkgs/by-name/ap/apparency/package.nix
index 7eacc1aa7da6..216ea055a97b 100644
--- a/pkgs/by-name/ap/apparency/package.nix
+++ b/pkgs/by-name/ap/apparency/package.nix
@@ -6,17 +6,17 @@
 }:
 
 let
-  snapshot = "20240601172844";
+  snapshot = "20250105225747";
 in
 stdenv.mkDerivation {
   pname = "apparency";
-  version = "2.0";
+  version = "2.2";
 
   src = fetchurl {
     # Use externally archived download URL because
     # upstream does not provide stable URLs for versioned releases
     url = "https://web.archive.org/web/${snapshot}/https://www.mothersruin.com/software/downloads/Apparency.dmg";
-    hash = "sha256-XKxWxqfxy9AQneILLrN9XqLt4/k2N8yumZ5mrSvczFk=";
+    hash = "sha256-nktNbyJOXDydQPwb43Uq3nQv65XcwrqZTKu5OCcLyfU=";
   };
 
   nativeBuildInputs = [ undmg ];
@@ -34,10 +34,10 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    description = "App That Opens Apps";
+    description = "Toolkit for analysing macOS applications";
     homepage = "https://www.mothersruin.com/software/Apparency/";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ andre4ik3 ];
     mainProgram = "appy";
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
