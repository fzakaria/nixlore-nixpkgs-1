From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl2-compat: 2.30.52 -> 2.32.52
Date: Mon, 03 Mar 2025 15:47:32 +0000
Message-ID: <386759.patch.6ef3f69fce09@nixpkgs.nixlore.dev>
In-Reply-To: <386759@nixpkgs.nixlore.dev>
References: <386759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386759/commits/6ef3f69fce0930f6eea72b2cf4a06ce34585f5a0
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libsdl-org/sdl2-compat/releases/tag/release-2.32.52

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/by-name/sd/sdl2-compat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index d64f5435a65d..6d4507dc41ae 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl2-compat";
-  version = "2.30.52";
+  version = "2.32.52";
 
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "sdl2-compat";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-pdY+yrLWIjMTjmKdYvX4DjzXy2cKaw6P90BPu8K163k";
+    hash = "sha256-adtFcBFclfub//KGpxqObuTIZbh9r4k/jdJEnP1Hzpw=";
   };
 
   nativeBuildInputs = [
