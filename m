From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.wtf-peewee: 3.0.5 -> 3.0.6
Date: Mon, 02 Dec 2024 08:17:40 +0000
Message-ID: <361014.patch.dfc70891556b@nixpkgs.nixlore.dev>
In-Reply-To: <361014@nixpkgs.nixlore.dev>
References: <361014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361014/commits/dfc70891556b4b33da7943c03583f991c8ec46bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wtf-peewee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wtf-peewee/default.nix b/pkgs/development/python-modules/wtf-peewee/default.nix
index 73f5cc14b401..932b96d349bc 100644
--- a/pkgs/development/python-modules/wtf-peewee/default.nix
+++ b/pkgs/development/python-modules/wtf-peewee/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage rec {
   pname = "wtf-peewee";
-  version = "3.0.5";
+  version = "3.0.6";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LQbOWg65rPTSLRVK5vvqmdsRsXaDgcYZ54oqxgpWGRU=";
+    hash = "sha256-gZZEam46tk8SJ/ulqKsxvoF3X3PYGfdfyv7P1cDAC5I=";
   };
 
   nativeBuildInputs = [ setuptools ];
