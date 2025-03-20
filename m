From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] gd: correct licence information
Date: Thu, 20 Mar 2025 09:38:32 +0000
Message-ID: <391525.patch.393d479549d7@nixpkgs.nixlore.dev>
In-Reply-To: <391525@nixpkgs.nixlore.dev>
References: <391525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391525/commits/393d479549d711c6fba9864aacb0b095563cdb7a
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
index aa59347364d2..6bf6d4f276a9 100644
--- a/pkgs/by-name/gd/gd/package.nix
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://libgd.github.io/";
     description = "Dynamic image creation library";
-    license = lib.licenses.free; # some custom license
+    license = lib.licenses.gd;
     platforms = lib.platforms.unix;
     maintainers = [ ];
   };
