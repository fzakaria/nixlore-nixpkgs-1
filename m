From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] python313Packages.pyrympro: 0.0.8 -> 0.0.9
Date: Sat, 22 Feb 2025 04:09:35 +0000
Message-ID: <384144.patch.b38024eb55fe@nixpkgs.nixlore.dev>
In-Reply-To: <384144@nixpkgs.nixlore.dev>
References: <384144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384144/commits/b38024eb55fe2bc8ee41b0890b503254bb675d4d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OnFreund/pyrympro/compare/refs/tags/v0.0.8...v0.0.9
---
 pkgs/development/python-modules/pyrympro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyrympro/default.nix b/pkgs/development/python-modules/pyrympro/default.nix
index a53c74cee613..ad276f76dd3c 100644
--- a/pkgs/development/python-modules/pyrympro/default.nix
+++ b/pkgs/development/python-modules/pyrympro/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pyrympro";
-  version = "0.0.8";
+  version = "0.0.9";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "OnFreund";
     repo = "pyrympro";
     tag = "v${version}";
-    hash = "sha256-mRvKLPgtBgmFDTHqra7GslxsgsJpQ2w/DE0Zgz5jujk=";
+    hash = "sha256-+KgYdiVuX8Ycw0Odte/EXsoWiMaLmTU6zTeJCw9jwvs=";
   };
 
   build-system = [ setuptools ];
