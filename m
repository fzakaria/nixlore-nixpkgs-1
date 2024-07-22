From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pyhton3Packages.databricks-sql-connector: Relax verison constraint for pyarrow
Date: Mon, 22 Jul 2024 11:28:27 +0000
Message-ID: <329134.patch.67716d9d61cc@nixpkgs.nixlore.dev>
In-Reply-To: <329134@nixpkgs.nixlore.dev>
References: <329134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329134/commits/67716d9d61ccb39a828d422d3336672b2564cd08
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-sql-connector/default.nix          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index eed3ac235b17..26b5588c673c 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "numpy"
     "thrift"
+    "pyarrow"
   ];
 
   nativeBuildInputs = [
