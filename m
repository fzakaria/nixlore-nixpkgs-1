From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.19.8 -> 0.19.9
Date: Sat, 05 Apr 2025 00:35:45 +0000
Message-ID: <396160.patch.f49924ae23d4@nixpkgs.nixlore.dev>
In-Reply-To: <396160@nixpkgs.nixlore.dev>
References: <396160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396160/commits/f49924ae23d40131a8dae4280e292ceaba4d35b6
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 91f0c897aa6a..c3e2c9ad38f1 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -76,17 +76,17 @@
 }:
 
 let
-  version = "0.19.8";
+  version = "0.19.9";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     tag = "v${version}";
-    hash = "sha256-hveMyGeu9RhdtWMbV/4GQ4KUNfjSt0CKyW7Yx8QtlLM=";
+    hash = "sha256-DMV55Tweb2fKWbSTMwx2ZkeJDl+YNcEx/hRkrqMGSgI=";
   };
 
   gpu-stats = rustPlatform.buildRustPackage {
     pname = "gpu-stats";
-    version = "0.3.0";
+    version = "0.19.9";
     inherit src;
 
     sourceRoot = "${src.name}/gpu_stats";
