From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foomatic-db: 0-unstable-2024-08-13 -> 0-unstable-2024-12-05
Date: Fri, 06 Dec 2024 14:56:07 +0000
Message-ID: <362443.patch.ab8c8edc97d6@nixpkgs.nixlore.dev>
In-Reply-To: <362443@nixpkgs.nixlore.dev>
References: <362443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362443/commits/ab8c8edc97d64477ec8c838ea2d5e9be0e0fde1e
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds one Oki printer PPD file.
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 4ac77e20f8d6..d35d3915eb33 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -13,15 +13,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2024-08-13";
+  version = "0-unstable-2024-12-05";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "359508733741039b65c86e7a1318a89862e03b13";
-    hash = "sha256-DSduuSC9XX2+fS2XOQ4/FrmBzOu7rgfNDeLzpcBplsY=";
+    rev = "9a7a08318598fea569cf073489709899c9af6143";
+    hash = "sha256-7vvJPhUa4oDe101Iv897LoChNIcdTa4LviLUndHxWtw=";
   };
 
   buildInputs = [ cups cups-filters ghostscript gnused perl ];
