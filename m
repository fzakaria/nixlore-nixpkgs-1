From: "tklk" <techknowlogick@gitea.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firecracker: 1.9.0 -> 1.10.1
Date: Sat, 21 Dec 2024 02:43:26 +0000
Message-ID: <366986.patch.29c2505680f5@nixpkgs.nixlore.dev>
In-Reply-To: <366986@nixpkgs.nixlore.dev>
References: <366986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366986/commits/29c2505680f5580799bb3310f1e8ea5589cd9aa9
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/firecracker-microvm/firecracker/compare/v1.9.0...v1.10.1

Changelog: https://github.com/firecracker-microvm/firecracker/releases/tag/v1.10.1
---
 pkgs/by-name/fi/firecracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firecracker/package.nix b/pkgs/by-name/fi/firecracker/package.nix
index ffd22a70bf03..aba33db037f0 100644
--- a/pkgs/by-name/fi/firecracker/package.nix
+++ b/pkgs/by-name/fi/firecracker/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "1.9.0";
+  version = "1.10.1";
   # nixpkgs-update: no auto update
 
   suffix =
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   sourceRoot = ".";
   src = dlbin {
     x86_64-linux = "sha256-lcE3QMfKGm37QOD1HNCp7v7h8iPNLDU4dV0Dw6m6Ujc=";
-    aarch64-linux = "sha256-xVZOdt7CuOgJLFLw+KTF9FzzF5HpWpMC9DYKdx33j2k=";
+    aarch64-linux = "sha256-njZBBx3hQJea+qwMUv3BB7rro5i9tXCcEvd+5Gkgf80=";
   };
 
   dontConfigure = true;
