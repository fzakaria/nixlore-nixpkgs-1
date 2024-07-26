From: "jh-devv" <jesper.halenius@jh-devv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] cosmic-player: lint
Date: Fri, 26 Jul 2024 12:54:15 +0000
Message-ID: <330167.patch.b3e691689bbf@nixpkgs.nixlore.dev>
In-Reply-To: <330167@nixpkgs.nixlore.dev>
References: <330167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330167/commits/b3e691689bbfa0090d6f1c76081d4866b63e8b95
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

forgot to do this before :3
---
 pkgs/by-name/co/cosmic-player/package.nix | 28 +++++++++++------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 902c18f15c5f..b195227cd40f 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -1,4 +1,4 @@
-{ 
+{
   lib,
   stdenv,
   fetchFromGitHub,
@@ -41,22 +41,22 @@ rustPlatform.buildRustPackage rec {
       "smithay-clipboard-0.8.0" = "sha256-MqzynFCZvzVg9/Ry/zrbH5R6//erlZV+nmQ2St63Wnc=";
       "taffy-0.3.11" = "sha256-SCx9GEIJjWdoNVyq+RZAGn0N71qraKZxf9ZWhvyzLaI=";
       "winit-0.29.10" = "sha256-ScTII2AzK3SC8MVeASZ9jhVWsEaGrSQ2BnApTxgfxK4=";
-  };
+    };
   };
 
-  nativeBuildInputs = [ 
-    just 
-    pkg-config 
-    makeBinaryWrapper 
-    rustPlatform.bindgenHook 
+  nativeBuildInputs = [
+    just
+    pkg-config
+    makeBinaryWrapper
+    rustPlatform.bindgenHook
   ];
-  
-  buildInputs = [ 
-    wayland 
-    libxkbcommon 
-    alsa-lib 
-    ffmpeg 
-    llvmPackages.clang 
+
+  buildInputs = [
+    wayland
+    libxkbcommon
+    alsa-lib
+    ffmpeg
+    llvmPackages.clang
   ];
 
   dontUseJustBuild = true;
