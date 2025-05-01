From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwax: add missing dependency, unbreak
Date: Thu, 01 May 2025 22:21:35 +0000
Message-ID: <403474.patch.ded46c6daf7e@nixpkgs.nixlore.dev>
In-Reply-To: <403474@nixpkgs.nixlore.dev>
References: <403474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403474/commits/ded46c6daf7ef2152bca29321ceebae410efa5c3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwax/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
index ddfdcc9db07f..5839f8511126 100644
--- a/pkgs/by-name/xw/xwax/package.nix
+++ b/pkgs/by-name/xw/xwax/package.nix
@@ -5,6 +5,7 @@
   SDL,
   SDL_ttf,
   jack2,
+  alsa-lib,
   libmpg123,
   ffmpeg,
   cdparanoia,
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # audio server
     jack2
+    alsa-lib
 
     # audio decoder
     libmpg123
