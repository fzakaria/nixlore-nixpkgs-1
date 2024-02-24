From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] rPackages.VariantAnnotation: fix build
Date: Sat, 24 Feb 2024 20:57:27 +0000
Message-ID: <291230.patch.0b17d13eb21e@nixpkgs.nixlore.dev>
In-Reply-To: <291230@nixpkgs.nixlore.dev>
References: <291230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291230/commits/0b17d13eb21e5dcb797b73b6a8ad26a84d21870c
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8efd1ff17653..108f90afd47e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -481,7 +481,6 @@ let
     Rsamtools = with pkgs; [ zlib.dev curl.dev bzip2 xz ];
     rtracklayer = [ pkgs.zlib.dev ];
     affyio = [ pkgs.zlib.dev ];
-    VariantAnnotation = with pkgs; [ zlib.dev curl.dev ];
     snpStats = [ pkgs.zlib.dev ];
     vcfppR = [ pkgs.curl.dev pkgs.bzip2 pkgs.zlib.dev pkgs.xz];
     hdf5r = [ pkgs.hdf5.dev ];
@@ -626,6 +625,7 @@ let
     jackalope = with pkgs; [ zlib.dev xz.dev ];
     largeList = [ pkgs.zlib.dev ];
     mappoly = [ pkgs.zlib.dev ];
+    VariantAnnotation = with pkgs; [ zlib.dev curl.dev bzip2.dev xz.dev ];
     matchingMarkets = [ pkgs.zlib.dev ];
     methylKit = [ pkgs.zlib.dev ];
     ndjson = [ pkgs.zlib.dev ];
