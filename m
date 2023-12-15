From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python311Packages.torchvision: 0.16.1 -> 0.16.2
Date: Fri, 15 Dec 2023 08:27:16 +0000
Message-ID: <274395.patch.fb35b19424d9@nixpkgs.nixlore.dev>
In-Reply-To: <274395@nixpkgs.nixlore.dev>
References: <274395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274395/commits/fb35b19424d9360532a8ebc525a94337d77fb600
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pytorch/vision/releases/tag/v0.16.2
---
 pkgs/development/python-modules/torchvision/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index f2db9c3d1550..351c224ec2ab 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -18,7 +18,7 @@ let
   inherit (cudaPackages) backendStdenv cudaVersion;
 
   pname = "torchvision";
-  version = "0.16.1";
+  version = "0.16.2";
   format = "setuptools";
 in
 buildPythonPackage {
@@ -28,7 +28,7 @@ buildPythonPackage {
     owner = "pytorch";
     repo = "vision";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TsYBDtedTQ3+F3LM4JwzkGH2XOr0WSp1Au5YoR07rSA=";
+    hash = "sha256-fSFoMZbF0bYqonvgoNAE8ZzwCsjhCdVo2BJ0pOC2zd0=";
   };
 
   nativeBuildInputs = [
