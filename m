From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclonk: drop non-mandatory dependency libXrandr
Date: Fri, 09 May 2025 07:17:10 +0000
Message-ID: <405496.patch.f4b495ea0aaf@nixpkgs.nixlore.dev>
In-Reply-To: <405496@nixpkgs.nixlore.dev>
References: <405496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405496/commits/f4b495ea0aafa0b7cac49bd7506dddac927e9341
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying missing libX11 dependency was solved by #403479.
---
 pkgs/by-name/op/openclonk/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
index 0626cf498086..267bcc1cfa0d 100644
--- a/pkgs/by-name/op/openclonk/package.nix
+++ b/pkgs/by-name/op/openclonk/package.nix
@@ -23,7 +23,6 @@
   libogg,
   libpng,
   libvorbis,
-  libXrandr,
   openal,
   readline,
   SDL2,
@@ -86,7 +85,6 @@ stdenv.mkDerivation {
     libogg
     libpng
     libvorbis
-    libXrandr
     openal
     readline
     SDL2
