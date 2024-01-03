From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] Add fetchFromGitHub
Date: Wed, 03 Jan 2024 21:07:18 +0000
Message-ID: <278570.patch.754fa82eca26@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/754fa82eca26f7422f282f468a8bacc23220de0b
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogauracore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rogauracore/package.nix b/pkgs/by-name/ro/rogauracore/package.nix
index b19ad38204f5..b676f5732f32 100644
--- a/pkgs/by-name/ro/rogauracore/package.nix
+++ b/pkgs/by-name/ro/rogauracore/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchgit, libusb1, autoreconfHook }:
+{ lib, stdenv, fetchFromGitHub, libusb1, autoreconfHook }:
 
 stdenv.mkDerivation rec {
   pname = "rogauracore";
