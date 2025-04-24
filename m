From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] renpy: drop `RENPY_DEPS_INSTALL`
Date: Thu, 24 Apr 2025 19:00:55 +0000
Message-ID: <401526.patch.d151e48c63c3@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/d151e48c63c36ee9b4ec5eb3d07e1cda9cae9b55
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was removed by upstream in
<https://github.com/renpy/renpy/commit/f2d3e0d20e2e4267bf9ff0bd0d482f1fd4a5a2fc>.
---
 pkgs/by-name/re/renpy/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
index dc72a086f7e0..bdc76102fdc4 100644
--- a/pkgs/by-name/re/renpy/package.nix
+++ b/pkgs/by-name/re/renpy/package.nix
@@ -65,20 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
       tkinter
     ]);
 
-  RENPY_DEPS_INSTALL = lib.concatStringsSep "::" [
-    ffmpeg.lib
-    freetype
-    fribidi
-    glew.dev
-    harfbuzz.dev
-    libGL
-    libGLU
-    libpng
-    SDL2
-    (lib.getDev SDL2)
-    zlib
-  ];
-
   enableParallelBuilding = true;
 
   patches = [
