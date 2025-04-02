From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] scummvm: add missing libX11
Date: Wed, 02 Apr 2025 14:20:33 +0000
Message-ID: <395499.patch.47539b7a0d36@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/47539b7a0d36c333777cebf65331320260c2d224
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scummvm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
index ea8b0bf1cf0c..fe583be48a4a 100644
--- a/pkgs/games/scummvm/default.nix
+++ b/pkgs/games/scummvm/default.nix
@@ -16,6 +16,7 @@
   libvorbis,
   libGLU,
   libGL,
+  libX11,
   SDL2,
   zlib,
   Cocoa,
@@ -65,6 +66,7 @@ stdenv.mkDerivation rec {
       libtheora
       libvorbis
       SDL2
+      libX11
       zlib
     ];
 
