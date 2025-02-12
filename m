From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.type-infer: 0.0.20 -> 0.0.21
Date: Wed, 12 Feb 2025 09:30:33 +0000
Message-ID: <381412.patch.ca22d0a6d5ed@nixpkgs.nixlore.dev>
In-Reply-To: <381412@nixpkgs.nixlore.dev>
References: <381412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381412/commits/ca22d0a6d5edaefe75d7bbc94e2f0d21824a3c96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/type-infer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
index 80bc703c8405..eb9f370a0415 100644
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ b/pkgs/development/python-modules/type-infer/default.nix
@@ -28,7 +28,7 @@ let
     ];
   };
 
-  version = "0.0.20";
+  version = "0.0.21";
   tag = "v${version}";
 in
 buildPythonPackage rec {
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     owner = "mindsdb";
     repo = "type_infer";
     inherit tag;
-    hash = "sha256-2Y+NPwUnQMj0oXoCMfUOG40lqduy9GTcqxfyuFDOkHc=";
+    hash = "sha256-Q5f4WihaT88R+x4jMUuRNBvWglkGdS5oi+o9jOk+tSE=";
   };
 
   pythonRelaxDeps = [
