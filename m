From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryninja-free: 4.2.6455 -> 5.0.7290
Date: Sun, 27 Apr 2025 14:25:41 +0000
Message-ID: <402302.patch.40aa16f9ff62@nixpkgs.nixlore.dev>
In-Reply-To: <402302@nixpkgs.nixlore.dev>
References: <402302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402302/commits/40aa16f9ff62c0c012cc3884e90172d1be7c10ec
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binaryninja-free/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index 2162a141318b..a9563ea30631 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -19,11 +19,11 @@
 }:
 stdenv.mkDerivation rec {
   pname = "binaryninja-free";
-  version = "4.2.6455";
+  version = "5.0.7290";
 
   src = fetchurl {
-    url = "https://web.archive.org/web/20241209150225/https://cdn.binary.ninja/installers/binaryninja_free_linux.zip";
-    hash = "sha256-NOVuLmko8iYcJ/0fr0DNw7xPEC8EhT/SzcFWtNmjlYI=";
+    url = "https://web.archive.org/web/20250426133400/https://cdn.binary.ninja/installers/binaryninja_free_linux.zip";
+    hash = "sha256-Fzdv+454Ajj8IxmdcxvcDGePFsTmmyPpnfBXge4p8iU=";
   };
 
   icon = fetchurl {
@@ -80,6 +80,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    changelog = "https://binary.ninja/changelog/#${lib.replaceStrings [ "." ] [ "-" ] version}";
     description = "Interactive decompiler, disassembler, debugger";
     homepage = "https://binary.ninja/";
     license = {
