From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.18.5 -> 0.18.7
Date: Thu, 14 Nov 2024 00:31:49 +0000
Message-ID: <355784.patch.04261cc4dc2b@nixpkgs.nixlore.dev>
In-Reply-To: <355784@nixpkgs.nixlore.dev>
References: <355784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355784/commits/04261cc4dc2b0ecb70416f666e60707e5d20d74a
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 6967bfca9bc8..f3c4c033a4a2 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -75,17 +75,17 @@
 }:
 
 let
-  version = "0.18.5";
+  version = "0.18.7";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     rev = "refs/tags/v${version}";
-    hash = "sha256-nx50baneYSSIWPAIOkUk4cGCNpWAhv7IwFDQJ4vUMiw=";
+    hash = "sha256-SfMtXtQlUdYKZ0jSFNZnFFh4flMDNKbR/KdKvJNh7Oc=";
   };
 
   gpu-stats = rustPlatform.buildRustPackage rec {
     pname = "gpu-stats";
-    version = "0.2.0";
+    version = "0.18.7";
     inherit src;
 
     sourceRoot = "${src.name}/gpu_stats";
