From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] cosmic-player: format
Date: Fri, 26 Jul 2024 12:54:12 +0000
Message-ID: <330167.patch.791decd0e736@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/791decd0e7367a89ec2d9d88a0e13b88bbdb7b1f
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Cameron Dugan <Cameron.s.dugan@gmail.com>
---
 pkgs/by-name/co/cosmic-player/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index e3226605d941..57cb5f1fd7e9 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -54,7 +54,13 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs =
     [ just pkg-config makeBinaryWrapper rustPlatform.bindgenHook ];
-  buildInputs = [ wayland libxkbcommon alsa-lib ffmpeg llvmPackages.clang ];
+  buildInputs = [ 
+    wayland 
+    libxkbcommon 
+    alsa-lib 
+    ffmpeg 
+    llvmPackages.clang 
+  ];
 
   dontUseJustBuild = true;
 
