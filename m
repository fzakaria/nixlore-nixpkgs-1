From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shap: drop nose dependency
Date: Wed, 21 Aug 2024 02:19:59 +0000
Message-ID: <336218.patch.96f79137539d@nixpkgs.nixlore.dev>
In-Reply-To: <336218@nixpkgs.nixlore.dev>
References: <336218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336218/commits/96f79137539dba1792f5a711a552ae82cc8ff893
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/shap/default.nix b/pkgs/development/python-modules/shap/default.nix
index 65f6a1628a98..25246028a514 100644
--- a/pkgs/development/python-modules/shap/default.nix
+++ b/pkgs/development/python-modules/shap/default.nix
@@ -11,7 +11,6 @@
   lightgbm,
   lime,
   matplotlib,
-  nose,
   numba,
   numpy,
   oldest-supported-numpy,
@@ -108,7 +107,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     ipython
     matplotlib
-    nose
     pytest-mpl
     pytestCheckHook
     # optional dependencies, which only serve to enable more tests:
