From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.multiset: 3.1.0 -> 3.2.0
Date: Tue, 27 Aug 2024 14:23:55 +0000
Message-ID: <337723.patch.f33eea32b2a1@nixpkgs.nixlore.dev>
In-Reply-To: <337723@nixpkgs.nixlore.dev>
References: <337723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337723/commits/f33eea32b2a11fdffb4a0fc8c75d313f522f48ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multiset/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/multiset/default.nix b/pkgs/development/python-modules/multiset/default.nix
index 917a8c7e3a0f..d1cbbfb100c5 100644
--- a/pkgs/development/python-modules/multiset/default.nix
+++ b/pkgs/development/python-modules/multiset/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "multiset";
-  version = "3.1.0";
+  version = "3.2.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jpPlhvaI0uKwD6WEPiqC9p6XHhrHrT14+dKkdgjem6Y=";
+    hash = "sha256-fFmnhihLnDOd9PIZ3LtM5fRNOsGyD5ImNsTXieic97U=";
   };
 
   postPatch = ''
