From: "kfollesdal" <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pyhton3Packages.databricks-sql-connector: Add missing dependencis
Date: Mon, 22 Jul 2024 11:28:26 +0000
Message-ID: <329134.patch.63f1c42f796a@nixpkgs.nixlore.dev>
In-Reply-To: <329134@nixpkgs.nixlore.dev>
References: <329134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329134/commits/63f1c42f796a124c8fd31522752bd942f52946f1
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/databricks-sql-connector/default.nix       | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 126957a9fa70..eed3ac235b17 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -14,6 +14,8 @@
   pythonOlder,
   sqlalchemy,
   thrift,
+  requests,
+  urllib3,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +51,8 @@ buildPythonPackage rec {
     pyarrow
     sqlalchemy
     thrift
+    requests
+    urllib3
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
