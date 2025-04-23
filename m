From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] torus-trooper: fix build
Date: Wed, 23 Apr 2025 17:45:12 +0000
Message-ID: <401186.patch.272e10004724@nixpkgs.nixlore.dev>
In-Reply-To: <401186@nixpkgs.nixlore.dev>
References: <401186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401186/commits/272e100047242bfff5f1477bef52f57d1a09792a
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torus-trooper/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/to/torus-trooper/package.nix b/pkgs/by-name/to/torus-trooper/package.nix
index f3a98d48e04f..7043ce8e51b5 100644
--- a/pkgs/by-name/to/torus-trooper/package.nix
+++ b/pkgs/by-name/to/torus-trooper/package.nix
@@ -5,6 +5,8 @@
   fetchurl,
   unzip,
   gdc,
+  libGL,
+  libGLU,
   SDL,
   SDL_mixer,
   bulletml,
@@ -61,6 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    libGL
+    libGLU
     SDL
     SDL_mixer
     bulletml
