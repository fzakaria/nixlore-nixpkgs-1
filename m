From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fints: 4.2.0 -> 4.2.3
Date: Wed, 11 Dec 2024 03:50:35 +0000
Message-ID: <364106.patch.1035bd8668de@nixpkgs.nixlore.dev>
In-Reply-To: <364106@nixpkgs.nixlore.dev>
References: <364106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364106/commits/1035bd8668deec43643f191cc1eb445e37d287ce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/raphaelm/python-fints/compare/v4.2.0...v4.2.3
---
 pkgs/development/python-modules/fints/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
index deaaf1fd1adf..e51e05d1d3b2 100644
--- a/pkgs/development/python-modules/fints/default.nix
+++ b/pkgs/development/python-modules/fints/default.nix
@@ -13,17 +13,17 @@
 }:
 
 buildPythonPackage rec {
-  version = "4.2.0";
+  version = "4.2.3";
   pname = "fints";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "python-fints";
-    rev = "v${version}";
-    hash = "sha256-BM57Ov36DEJVH5DBm/mJife16iaFfjlQrF0IXRziM2A=";
+    tag = "v${version}";
+    hash = "sha256-QR5/mAll6vuP+hJo/oguynLLsGawhTQNaU6TCgww9yM=";
   };
 
   pythonRemoveDeps = [ "enum-tools" ];
