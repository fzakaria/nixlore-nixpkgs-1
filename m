From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL_gpu: Format using nixfmt-rfc-style
Date: Tue, 05 Nov 2024 02:04:22 +0000
Message-ID: <353747.patch.c06d108c2769@nixpkgs.nixlore.dev>
In-Reply-To: <353747@nixpkgs.nixlore.dev>
References: <353747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353747/commits/c06d108c276991ee56c2cca9a84d813a7c66b1c1
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_gpu/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_gpu/package.nix b/pkgs/by-name/sd/SDL_gpu/package.nix
index 5165099d4488..2b0d9865f7bd 100644
--- a/pkgs/by-name/sd/SDL_gpu/package.nix
+++ b/pkgs/by-name/sd/SDL_gpu/package.nix
@@ -37,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "SDL_gpu_BUILD_TESTS" false)
   ];
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   strictDeps = true;
 
@@ -45,8 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for high-performance, modern 2D graphics with SDL written in C";
     homepage = "https://grimfang4.github.io/sdl-gpu";
     license = lib.licenses.mit;
-    maintainers = lib.teams.sdl.members
-                  ++ (with lib.maintainers; [ ]);
+    maintainers = lib.teams.sdl.members ++ (with lib.maintainers; [ ]);
     inherit (SDL2.meta) platforms;
   };
 })
