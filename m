From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlib: 4.4.0.20231231 -> 4.5.0.20241231
Date: Wed, 01 Jan 2025 16:10:39 +0000
Message-ID: <369994.patch.52ca86359248@nixpkgs.nixlore.dev>
In-Reply-To: <369994@nixpkgs.nixlore.dev>
References: <369994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369994/commits/52ca86359248573a9f84edeecf7e74523870ce4e
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/newlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index e891cf39dc3a..3794b631f8ce 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newlib";
-  version = "4.4.0.20231231";
+  version = "4.5.0.20241231";
 
   src = fetchurl {
     url = "ftp://sourceware.org/pub/newlib/newlib-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-DBZqOeG/CVHfr81olJ/g5LbTZYCB1igvOa7vxjEPLxM=";
+    sha256 = "sha256-M/EmBeAFSWWZbCXBOCs+RjsK+ReZAB9buMBjDy7IyFI=";
   };
 
   patches = lib.optionals nanoizeNewlib [
