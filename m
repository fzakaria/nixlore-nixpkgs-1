From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nominal-api: 0.708.0 -> 0.739.0
Date: Mon, 09 Jun 2025 02:04:45 +0000
Message-ID: <415162.patch.9c35b4df6c9c@nixpkgs.nixlore.dev>
In-Reply-To: <415162@nixpkgs.nixlore.dev>
References: <415162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415162/commits/9c35b4df6c9cdc1b7b1a9b3182d4df116bf68ffb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nominal-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nominal-api/default.nix b/pkgs/development/python-modules/nominal-api/default.nix
index 23973567b65f..c725845d93d7 100644
--- a/pkgs/development/python-modules/nominal-api/default.nix
+++ b/pkgs/development/python-modules/nominal-api/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "nominal-api";
-  version = "0.708.0";
+  version = "0.739.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "nominal_api";
-    hash = "sha256-gaMQ4bLhdBkDTUoHP5Cb0vS5emNcYga5eTvV2TEWQiU=";
+    hash = "sha256-TjBLtxstazK+GJMvYnU4geLTcwb1Wic7eGG5344LCSA=";
   };
 
   build-system = [ setuptools ];
