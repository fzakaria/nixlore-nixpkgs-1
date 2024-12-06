From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objconv: 2.54 -> 2.54.1
Date: Fri, 06 Dec 2024 05:18:45 +0000
Message-ID: <362309.patch.d3bf1f6db4fd@nixpkgs.nixlore.dev>
In-Reply-To: <362309@nixpkgs.nixlore.dev>
References: <362309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362309/commits/d3bf1f6db4fdcfcb53a6504674f73d531828e4c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objconv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ob/objconv/package.nix b/pkgs/by-name/ob/objconv/package.nix
index c811925fbe63..d87d65f47474 100644
--- a/pkgs/by-name/ob/objconv/package.nix
+++ b/pkgs/by-name/ob/objconv/package.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "objconv";
-  version = "2.54";
+  version = "2.54.1";
 
   src = fetchurl {
     # Versioned archive of objconv sources maintained by orivej.
     url = "https://archive.org/download/objconv/${pname}-${version}.zip";
-    sha256 = "sha256-SDwnpPHc2NyctxKROrhjCDXs36WGj8js5blaQkUibWE=";
+    sha256 = "sha256-DFyo+8fvHEr+PMfMkBhxGliFr6y+i868SAKNHskMzHw=";
   };
 
   nativeBuildInputs = [ unzip ];
