From: =?utf-8?q?Tim_Kr=C3=A4uter?= <tim.kraeuterr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maude: 3.3.1 -> 3.4
Date: Sat, 03 Aug 2024 13:29:49 +0000
Message-ID: <331988.patch.7350d0bcf955@nixpkgs.nixlore.dev>
In-Reply-To: <331988@nixpkgs.nixlore.dev>
References: <331988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331988/commits/7350d0bcf955a92da897f9df54c5e4e27eb54eea
X-GitHub-Login: timKraeuter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/maude/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/maude/default.nix b/pkgs/development/interpreters/maude/default.nix
index f8d4e98c90b2..c4fd7f90136a 100644
--- a/pkgs/development/interpreters/maude/default.nix
+++ b/pkgs/development/interpreters/maude/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "3.3.1";
+  version = "3.4";
 in
 
 stdenv.mkDerivation {
@@ -13,8 +13,8 @@ stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "https://github.com/SRI-CSL/Maude/archive/refs/tags/Maude${version}.tar.gz";
-    sha256 = "ueM8qi3fLogWT8bA+ZyBnd9Zr9oOKuoiu2YpG6o5J1E=";
+    url = "https://github.com/maude-lang/Maude/archive/refs/tags/Maude${version}.tar.gz";
+    sha256 = "IXWEWAmh388NpNSt9wnOpLkzhZ09N+AStO2wn5dRT8o=";
   };
 
   nativeBuildInputs = [ flex bison unzip makeWrapper ];
