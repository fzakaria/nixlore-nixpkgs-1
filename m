From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: 0.18.5 -> 0.19.1
Date: Sat, 14 Dec 2024 00:34:21 +0000
Message-ID: <365069.patch.e70f911f2363@nixpkgs.nixlore.dev>
In-Reply-To: <365069@nixpkgs.nixlore.dev>
References: <365069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365069/commits/e70f911f23638cbd66d58023c54bb69fc0937394
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 321b42e7abfb..3cdf646ba711 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -76,17 +76,17 @@
 }:
 
 let
-  version = "0.18.5";
+  version = "0.19.1";
   src = fetchFromGitHub {
     owner = "wandb";
     repo = "wandb";
     rev = "refs/tags/v${version}";
-    hash = "sha256-nx50baneYSSIWPAIOkUk4cGCNpWAhv7IwFDQJ4vUMiw=";
+    hash = "sha256-80ULf+pq2HnZdfbpPVk8XPI1n2ZXc6yY5dHYrADrdDI=";
   };
 
   gpu-stats = rustPlatform.buildRustPackage rec {
     pname = "gpu-stats";
-    version = "0.2.0";
+    version = "0.19.1";
     inherit src;
 
     sourceRoot = "${src.name}/gpu_stats";
