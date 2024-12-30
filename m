From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] the-powder-toy: 98.2.365 -> 99.0.377
Date: Mon, 30 Dec 2024 07:04:24 +0000
Message-ID: <369313.patch.4273e2c391ff@nixpkgs.nixlore.dev>
In-Reply-To: <369313@nixpkgs.nixlore.dev>
References: <369313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369313/commits/4273e2c391fff635aba0ae7a91ef6b2f2d66bc69
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/The-Powder-Toy/The-Powder-Toy/releases/tag/v99.0.377
---
 pkgs/by-name/th/the-powder-toy/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/the-powder-toy/package.nix b/pkgs/by-name/th/the-powder-toy/package.nix
index 6f71e976eeff..c152efb70a1d 100644
--- a/pkgs/by-name/th/the-powder-toy/package.nix
+++ b/pkgs/by-name/th/the-powder-toy/package.nix
@@ -13,25 +13,27 @@
   meson,
   ninja,
   pkg-config,
+  python3,
   SDL2,
   stdenv,
   zlib,
 }:
 stdenv.mkDerivation rec {
   pname = "the-powder-toy";
-  version = "98.2.365";
+  version = "99.0.377";
 
   src = fetchFromGitHub {
     owner = "The-Powder-Toy";
     repo = "The-Powder-Toy";
     tag = "v${version}";
-    hash = "sha256-S2aUa25EnUfX6ShW6D+wHrsTLxTcCFcZ/uLE9EWGu4Q=";
+    hash = "sha256-U8qgA/YZ10Vy1uuPtOZ7sEIV3sC2mtmC8y7O9FUE62Y=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    python3
   ] ++ lib.optional stdenv.hostPlatform.isLinux copyDesktopItems;
 
   buildInputs = [
