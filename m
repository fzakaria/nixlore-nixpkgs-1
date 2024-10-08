From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.spark-parser: 1.8.9 -> 1.9.0
Date: Tue, 08 Oct 2024 23:58:57 +0000
Message-ID: <347365.patch.01a26436848d@nixpkgs.nixlore.dev>
In-Reply-To: <347365@nixpkgs.nixlore.dev>
References: <347365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347365/commits/01a26436848d9d142fb2d8cda39649f96c94a6bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spark-parser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spark-parser/default.nix b/pkgs/development/python-modules/spark-parser/default.nix
index f82b7df76342..46eea5136304 100644
--- a/pkgs/development/python-modules/spark-parser/default.nix
+++ b/pkgs/development/python-modules/spark-parser/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "spark-parser";
-  version = "1.8.9";
+  version = "1.9.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "spark_parser";
     inherit version;
-    sha256 = "0np2y4jcir4a4j18wws7yzkz2zj6nqhdhn41rpq8pyskg6wrgfx7";
+    sha256 = "sha256-3GbUjEJlxBM9tBqcX+nBxQKzsgFn3xWKDyNM0xcSz2Q=";
   };
 
   propagatedBuildInputs = [ click ];
