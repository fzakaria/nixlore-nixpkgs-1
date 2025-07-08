From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python312Packages.pybtex: no with lib; in meta
Date: Tue, 08 Jul 2025 12:41:55 +0000
Message-ID: <423464.patch.c6f393b9dfd1@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/c6f393b9dfd1b71b924616fc4cd4b1317325da9a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybtex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
index 94df8e4f62bb..4b6170fe336c 100644
--- a/pkgs/development/python-modules/pybtex/default.nix
+++ b/pkgs/development/python-modules/pybtex/default.nix
@@ -26,9 +26,9 @@ buildPythonPackage rec {
     sha256 = "818eae35b61733e5c007c3fcd2cfb75ed1bc8b4173c1f70b56cc4c0802d34755";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://pybtex.org/";
     description = "BibTeX-compatible bibliography processor written in Python";
-    license = licenses.mit;
+    license = lib.licenses.mit;
   };
 }
