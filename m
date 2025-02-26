From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fpm2: 0.90 -> 0.90.1
Date: Wed, 26 Feb 2025 12:41:42 +0000
Message-ID: <385242.patch.08d879c386dd@nixpkgs.nixlore.dev>
In-Reply-To: <385242@nixpkgs.nixlore.dev>
References: <385242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385242/commits/08d879c386ddf39a715039154d89c3bdb85c0874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fpm2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fpm2/package.nix b/pkgs/by-name/fp/fpm2/package.nix
index c3106ef1bdfc..d5dabc47ab71 100644
--- a/pkgs/by-name/fp/fpm2/package.nix
+++ b/pkgs/by-name/fp/fpm2/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fpm2";
-  version = "0.90";
+  version = "0.90.1";
 
   src = fetchurl {
     url = "https://als.regnet.cz/fpm2/download/fpm2-${version}.tar.xz";
-    sha256 = "1lfzja3vzd6l6hfvw8gvg4qkl5iy6gra5pa8gjlps9l63k2bjfhz";
+    sha256 = "sha256-G6PF5wlEc19jtqOxBTp/10dQiFYPDO/W6v9Oyzz1lZA=";
   };
 
   nativeBuildInputs = [
