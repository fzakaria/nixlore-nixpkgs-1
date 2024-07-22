From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pyhton3Packages.databricks-sql-connector: No longer need to relex version constrains for thrift and numpy
Date: Mon, 22 Jul 2024 11:28:28 +0000
Message-ID: <329134.patch.b69467e26e58@nixpkgs.nixlore.dev>
In-Reply-To: <329134@nixpkgs.nixlore.dev>
References: <329134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329134/commits/b69467e26e5858160975a571e41a31346731013d
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-sql-connector/default.nix         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 26b5588c673c..869ef8d4a76d 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -33,8 +33,6 @@ buildPythonPackage rec {
   };
 
   pythonRelaxDeps = [
-    "numpy"
-    "thrift"
     "pyarrow"
   ];
 
