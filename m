From: "Edwin Mackenzie-Owen" <edwin.mowen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waypipe: remove unused arguments
Date: Sat, 18 Jan 2025 16:15:22 +0000
Message-ID: <374838.patch.52b9eff35181@nixpkgs.nixlore.dev>
In-Reply-To: <374838@nixpkgs.nixlore.dev>
References: <374838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374838/commits/52b9eff35181c2d4b0b79a737f27d2f06eebe75f
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waypipe/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index d58ed7329061..c88051e51496 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -10,20 +10,15 @@
   lz4,
   zstd,
   ffmpeg,
-  libva,
   cargo,
   rustc,
-  git,
   vulkan-headers,
   vulkan-loader,
   shaderc,
-  vulkan-tools,
   llvmPackages,
   autoPatchelfHook,
-  wayland,
   wayland-scanner,
   rust-bindgen,
-  egl-wayland,
 }:
 llvmPackages.stdenv.mkDerivation rec {
   pname = "waypipe";
