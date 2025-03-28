From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ultralytics: 8.3.94 -> 8.3.99
Date: Fri, 28 Mar 2025 10:39:56 +0000
Message-ID: <393958.patch.587689cdd513@nixpkgs.nixlore.dev>
In-Reply-To: <393958@nixpkgs.nixlore.dev>
References: <393958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393958/commits/587689cdd513905f6bf6710104d31ad1bbab6e7c
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 690fd305564e..0321f44d9af8 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "ultralytics";
-  version = "8.3.94";
+  version = "8.3.99";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ultralytics";
     repo = "ultralytics";
     tag = "v${version}";
-    hash = "sha256-pDUF/uqtMA9xMK7G9Ka2XSr55jEka7DhWX9d2S3n6KA=";
+    hash = "sha256-k3YoW7XrfhVrUJPEyrJ0PPEssfkaOVl/Ls/sIro2P7I=";
   };
 
   build-system = [ setuptools ];
@@ -101,6 +101,7 @@ buildPythonPackage rec {
       "test_workflow"
       "test_yolo_world"
       "test_yolov10"
+      "test_yoloe"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # Fatal Python error: Aborted
