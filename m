From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.type-infer: 0.0.21 -> 0.0.22
Date: Sat, 03 May 2025 15:53:48 +0000
Message-ID: <403948.patch.f811640e2a33@nixpkgs.nixlore.dev>
In-Reply-To: <403948@nixpkgs.nixlore.dev>
References: <403948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403948/commits/f811640e2a33c61e384cc252434a6298bb28e1f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/type-infer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
index 4ce88d3b049f..719d0ade5298 100644
--- a/pkgs/development/python-modules/type-infer/default.nix
+++ b/pkgs/development/python-modules/type-infer/default.nix
@@ -29,7 +29,7 @@ let
     ];
   };
 
-  version = "0.0.21";
+  version = "0.0.22";
   tag = "v${version}";
 in
 buildPythonPackage {
@@ -37,13 +37,13 @@ buildPythonPackage {
   inherit version;
   pyproject = true;
 
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.13";
+  disabled = pythonOlder "3.10" || pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "mindsdb";
     repo = "type_infer";
     inherit tag;
-    hash = "sha256-Q5f4WihaT88R+x4jMUuRNBvWglkGdS5oi+o9jOk+tSE=";
+    hash = "sha256-xfm/dGZUF1UlQz/OXYYsHzSE+j5G/updfLzW0a4+vSM=";
   };
 
   pythonRelaxDeps = [
