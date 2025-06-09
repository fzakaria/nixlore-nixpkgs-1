From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lite-xl: dropped SDL2
Date: Mon, 09 Jun 2025 19:43:03 +0000
Message-ID: <415395.patch.dde0017c4d8d@nixpkgs.nixlore.dev>
In-Reply-To: <415395@nixpkgs.nixlore.dev>
References: <415395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415395/commits/dde0017c4d8ddea19ff7b61b5cfa5f985311f370
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lite-xl/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/lite-xl/package.nix b/pkgs/by-name/li/lite-xl/package.nix
index ae762f4edb66..c690b84dff08 100644
--- a/pkgs/by-name/li/lite-xl/package.nix
+++ b/pkgs/by-name/li/lite-xl/package.nix
@@ -8,7 +8,6 @@
   cmake,
   pcre2,
   pkg-config,
-  SDL2,
   sdl3,
   stdenv,
 }:
@@ -37,7 +36,6 @@ stdenv.mkDerivation {
     freetype
     lua5_4
     pcre2
-    SDL2
     sdl3
   ];
 
