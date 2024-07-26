From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] cosmic-player: format
Date: Fri, 26 Jul 2024 12:54:14 +0000
Message-ID: <330167.patch.6e32ba7f17b4@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/6e32ba7f17b4f7ae9127eb68eb1aa2541118ceec
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cameron Dugan <Cameron.s.dugan@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index af35c5394e24..902c18f15c5f 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -44,8 +44,13 @@ rustPlatform.buildRustPackage rec {
   };
   };
 
-  nativeBuildInputs =
-    [ just pkg-config makeBinaryWrapper rustPlatform.bindgenHook ];
+  nativeBuildInputs = [ 
+    just 
+    pkg-config 
+    makeBinaryWrapper 
+    rustPlatform.bindgenHook 
+  ];
+  
   buildInputs = [ 
     wayland 
     libxkbcommon 
