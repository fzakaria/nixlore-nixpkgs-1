From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surreal-engine: fix build with sdl2-compat
Date: Thu, 01 May 2025 22:17:03 +0000
Message-ID: <403472.patch.8700a0c2727a@nixpkgs.nixlore.dev>
In-Reply-To: <403472@nixpkgs.nixlore.dev>
References: <403472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403472/commits/8700a0c2727a32f6daa0fe80e8b28a8260e9cd94
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/surreal-engine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/su/surreal-engine/package.nix b/pkgs/by-name/su/surreal-engine/package.nix
index 71376ed3d3eb..4a6766060d3d 100644
--- a/pkgs/by-name/su/surreal-engine/package.nix
+++ b/pkgs/by-name/su/surreal-engine/package.nix
@@ -9,6 +9,7 @@
   openal,
   pkg-config,
   SDL2,
+  libX11,
   stdenv,
   vulkan-loader,
   wayland,
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libffi
     openal
     SDL2
+    libX11
     vulkan-loader
     wayland
     waylandpp
