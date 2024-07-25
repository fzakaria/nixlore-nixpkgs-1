From: "Saippua" <ollikos92@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mlflow: added setuptools dependency
Date: Thu, 25 Jul 2024 15:18:52 +0000
Message-ID: <329925.patch.370dda18ad1a@nixpkgs.nixlore.dev>
In-Reply-To: <329925@nixpkgs.nixlore.dev>
References: <329925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329925/commits/370dda18ad1a5432ae2548b08c920345ee636b07
X-GitHub-Login: saippua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MLFlow has runtime dependency on `setuptools`. For more information refer to https://github.com/mlflow/mlflow/issues/11330
---
 pkgs/development/python-modules/mlflow/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 923c39951657..90ad02236825 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -95,6 +95,7 @@ buildPythonPackage rec {
     requests
     scikit-learn
     scipy
+    setuptools
     #shap
     simplejson
     sqlalchemy
