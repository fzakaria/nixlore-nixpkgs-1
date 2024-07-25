From: "Olli Koskelainen" <ollikos92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added additional context to change
Date: Thu, 25 Jul 2024 15:18:53 +0000
Message-ID: <329925.patch.72194fcdcaa1@nixpkgs.nixlore.dev>
In-Reply-To: <329925@nixpkgs.nixlore.dev>
References: <329925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329925/commits/72194fcdcaa1f88105998674eb27164aaed7fa05
X-GitHub-Login: saippua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/development/python-modules/mlflow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 90ad02236825..35c9160fd5ef 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -95,7 +95,7 @@ buildPythonPackage rec {
     requests
     scikit-learn
     scipy
-    setuptools
+    setuptools # https://github.com/mlflow/mlflow/issues/11330
     #shap
     simplejson
     sqlalchemy
