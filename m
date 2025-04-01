From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dbf: 0.99.9 -> 0.99.10
Date: Tue, 01 Apr 2025 16:34:34 +0000
Message-ID: <395222.patch.bbea352f183a@nixpkgs.nixlore.dev>
In-Reply-To: <395222@nixpkgs.nixlore.dev>
References: <395222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395222/commits/bbea352f183a8251b4bd25dccc64c506df1f1dce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbf/default.nix b/pkgs/development/python-modules/dbf/default.nix
index 75969681b000..c4cd3561e851 100644
--- a/pkgs/development/python-modules/dbf/default.nix
+++ b/pkgs/development/python-modules/dbf/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "dbf";
-  version = "0.99.9";
+  version = "0.99.10";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MFEi1U0RNvrfDtV4HpvPgKTCibAh76z7Gnmj32IubYw=";
+    hash = "sha256-UAK7eleaUwLT22Nzjv4+nSUy6lSm9jAXbTUmQW/+AKI=";
   };
 
   # Workaround for https://github.com/ethanfurman/dbf/issues/48
