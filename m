From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easyeffects: 7.1.7 -> 7.1.8
Date: Mon, 19 Aug 2024 08:34:33 +0000
Message-ID: <335759.patch.49a22c7d3eaa@nixpkgs.nixlore.dev>
In-Reply-To: <335759@nixpkgs.nixlore.dev>
References: <335759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335759/commits/49a22c7d3eaa9e8a5545c8ae656f53f0666025d3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wwmm/easyeffects/compare/refs/tags/v7.1.7...v7.1.8

Changelog: https://github.com/wwmm/easyeffects/blob/v7.1.8/CHANGELOG.md
---
 pkgs/by-name/ea/easyeffects/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ea/easyeffects/package.nix b/pkgs/by-name/ea/easyeffects/package.nix
index 71f0882371af..21d897bc2fde 100644
--- a/pkgs/by-name/ea/easyeffects/package.nix
+++ b/pkgs/by-name/ea/easyeffects/package.nix
@@ -33,27 +33,27 @@
   pkg-config,
   rnnoise,
   rubberband,
-  speexdsp,
   soundtouch,
+  speexdsp,
   tbb,
   wrapGAppsHook4,
   zam-plugins,
   zita-convolver,
 }:
+
 let
   # Fix crashes with speexdsp effects
   speexdsp' = speexdsp.override { withFftw3 = false; };
 in
-
 stdenv.mkDerivation rec {
   pname = "easyeffects";
-  version = "7.1.7";
+  version = "7.1.8";
 
   src = fetchFromGitHub {
     owner = "wwmm";
     repo = "easyeffects";
-    rev = "v${version}";
-    hash = "sha256-y7we7/MQWweAoZkM8SuHiOTVyWFj9/foufLYBum/KKc=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-eDjtmr100WOCd0k0p3rUEtu6O9LlSGs43oaIXT07ikI=";
   };
 
   nativeBuildInputs = [
