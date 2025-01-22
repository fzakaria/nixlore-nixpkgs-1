From: "Ivan Oleynikov" <ivan.oleynikov95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump Google Earth version
Date: Wed, 22 Jan 2025 11:02:59 +0000
Message-ID: <375789.patch.07f999874192@nixpkgs.nixlore.dev>
In-Reply-To: <375789@nixpkgs.nixlore.dev>
References: <375789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375789/commits/07f9998741929c3595cc3a729fda312b23a2fb11
X-GitHub-Login: gnull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested the change, but looking at the similar version update in AUR, expect it to work fine:

https://aur.archlinux.org/cgit/aur.git/diff/PKGBUILD?h=google-earth-pro
---
 pkgs/applications/misc/googleearth-pro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 237345d6a388..66971cc8ec87 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -38,11 +38,11 @@ let
 in
 mkDerivation rec {
   pname = "googleearth-pro";
-  version = "7.3.6.9796";
+  version = "7.3.6.10201";
 
   src = fetchurl {
     url = "https://dl.google.com/linux/earth/deb/pool/main/g/google-earth-pro-stable/google-earth-pro-stable_${version}-r0_${arch}.deb";
-    sha256 = "sha256-Wv2jPGN7LC5T32WdX3W1BfGYrcXTNWTI1Wv+PmD0gNM=";
+    sha256 = "sha256-LqkXOSfE52+7x+Y0DBjYzvVKO0meytLNHuS/ia88FbI=";
   };
 
   nativeBuildInputs = [
