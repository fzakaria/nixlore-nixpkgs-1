From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.18.5 -> 0.18.6
Date: Thu, 07 Nov 2024 00:42:48 +0000
Message-ID: <354113.patch.79deb5de9b82@nixpkgs.nixlore.dev>
In-Reply-To: <354113@nixpkgs.nixlore.dev>
References: <354113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354113/commits/79deb5de9b8274b7ebfdf45b574de740ccdebd6b
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 6967bfca9bc8..fd0611162f8d 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -75,17 +75,17 @@
 }:
 
 let
-  version = "0.18.5";
+  version = "0.18.6";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     rev = "refs/tags/v${version}";
-    hash = "sha256-nx50baneYSSIWPAIOkUk4cGCNpWAhv7IwFDQJ4vUMiw=";
+    hash = "sha256-doon7CPtwXfI+PAF1hoLcYMQQ1INY2xP/lzxnyiu0/s=";
   };
 
   gpu-stats = rustPlatform.buildRustPackage rec {
     pname = "gpu-stats";
-    version = "0.2.0";
+    version = "0.18.6";
     inherit src;
 
     sourceRoot = "${src.name}/gpu_stats";
