From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asymptote: 3.01 -> 3.02
Date: Sat, 12 Apr 2025 12:54:56 +0000
Message-ID: <398136.patch.026ceae23cd9@nixpkgs.nixlore.dev>
In-Reply-To: <398136@nixpkgs.nixlore.dev>
References: <398136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398136/commits/026ceae23cd96262d16c8610b1df5f9f9ad146e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/asymptote/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/asymptote/default.nix b/pkgs/tools/graphics/asymptote/default.nix
index a5574cf8303d..95ee6d5f141f 100644
--- a/pkgs/tools/graphics/asymptote/default.nix
+++ b/pkgs/tools/graphics/asymptote/default.nix
@@ -36,7 +36,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.01";
+  version = "3.02";
   pname = "asymptote";
 
   outputs = [
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/asymptote/${finalAttrs.version}/asymptote-${finalAttrs.version}.src.tgz";
-    hash = "sha256-egUACsP2vwYx2uvSCZ8H/jLU9f17Siz8gFWwCNSXsIQ=";
+    hash = "sha256-Z5bec53elWwwxon7DPOSenEUe0lho32IOTPgJxM/xwo=";
   };
 
   # override with TeX Live containers to avoid building sty, docs from source
