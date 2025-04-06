From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] cataclysm-dda: add missing libX11
Date: Sun, 06 Apr 2025 18:03:05 +0000
Message-ID: <396612.patch.aebf0e1e6164@nixpkgs.nixlore.dev>
In-Reply-To: <396612@nixpkgs.nixlore.dev>
References: <396612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396612/commits/aebf0e1e61649fabfe24c744a442f3558f4ab176
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/cataclysm-dda/common.nix b/pkgs/games/cataclysm-dda/common.nix
index d580ef782896..24c33f9a0664 100644
--- a/pkgs/games/cataclysm-dda/common.nix
+++ b/pkgs/games/cataclysm-dda/common.nix
@@ -10,6 +10,7 @@
   SDL2_image,
   SDL2_mixer,
   SDL2_ttf,
+  libX11,
   freetype,
   zlib,
   debug,
@@ -31,6 +32,7 @@ let
     SDL2_image
     SDL2_mixer
     SDL2_ttf
+    libX11
     freetype
   ];
 
