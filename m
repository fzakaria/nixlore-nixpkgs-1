From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] warsow: add missing libX11
Date: Sun, 06 Apr 2025 18:03:07 +0000
Message-ID: <396612.patch.f73411064e9a@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/f73411064e9aef1c7a822b3a8409daf8aa17916e
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/warsow/engine.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/warsow/engine.nix b/pkgs/games/warsow/engine.nix
index 944827cdb062..e2c4e3bd020a 100644
--- a/pkgs/games/warsow/engine.nix
+++ b/pkgs/games/warsow/engine.nix
@@ -13,6 +13,7 @@
   libpng,
   SDL2,
   libGL,
+  libX11,
   openal,
   zlib,
 }:
@@ -52,6 +53,7 @@ stdenv.mkDerivation {
     libjpeg
     SDL2
     libGL
+    libX11
     openal
     zlib
     libpng
