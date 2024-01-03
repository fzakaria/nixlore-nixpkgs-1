From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] Delete comments
Date: Wed, 03 Jan 2024 21:07:19 +0000
Message-ID: <278570.patch.6ee6e27bd66b@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/6ee6e27bd66bed754476ffdf74732f0daa0e06fd
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogauracore/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
index b676f5732f32..4ab14c6e4475 100644
--- a/pkgs/by-name/ro/rogauracore/package.nix
+++ b/pkgs/by-name/ro/rogauracore/package.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libusb1
     autoreconfHook
-    #pkgs.boost
-    #pkgs.cmake
   ];
 
   configurePhase = ''
