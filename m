From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] endless-sky: add missing libX11
Date: Sun, 06 Apr 2025 18:02:53 +0000
Message-ID: <396612.patch.44358c27616c@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/44358c27616ccad3dba5af2804988c0482df153e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endless-sky/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/en/endless-sky/package.nix b/pkgs/by-name/en/endless-sky/package.nix
index 532d78085e5d..d19399b2eb62 100644
--- a/pkgs/by-name/en/endless-sky/package.nix
+++ b/pkgs/by-name/en/endless-sky/package.nix
@@ -5,6 +5,7 @@
   SDL2,
   libpng,
   libjpeg,
+  libX11,
   glew,
   openal,
   scons,
@@ -49,6 +50,7 @@ stdenv.mkDerivation rec {
     SDL2
     libpng
     libjpeg
+    libX11
     glew
     openal
     libmad
