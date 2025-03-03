From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.19.6 -> 0.19.7
Date: Mon, 03 Mar 2025 00:33:19 +0000
Message-ID: <386522.patch.afb77d376f02@nixpkgs.nixlore.dev>
In-Reply-To: <386522@nixpkgs.nixlore.dev>
References: <386522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386522/commits/afb77d376f02762c3169b5cac6f2656666410bbb
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index d724cc4afd6b..e457c75297c9 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -75,17 +75,17 @@
 }:
 
 let
-  version = "0.19.6";
+  version = "0.19.7";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-snyr0IlE4otk1ctWUrJEFAmHYsXe+k6qULCaO3aW0e4=";
+    hash = "sha256-c6ff8m9wN9FSriZsgNeN4xXNImNll50qM1aqU0wB19g=";
   };
 
   gpu-stats = rustPlatform.buildRustPackage {
     pname = "gpu-stats";
-    version = "0.3.0";
+    version = "0.19.7";
     inherit src;
 
     sourceRoot = "${src.name}/gpu_stats";
