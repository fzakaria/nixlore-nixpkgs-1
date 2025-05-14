From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pep8-naming: 0.15.0 -> 0.15.1
Date: Wed, 14 May 2025 14:21:08 +0000
Message-ID: <407030.patch.e6f3e62069bc@nixpkgs.nixlore.dev>
In-Reply-To: <407030@nixpkgs.nixlore.dev>
References: <407030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407030/commits/e6f3e62069bc7ed7d00e266161d8fdc625d9603c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pep8-naming/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pep8-naming/default.nix b/pkgs/development/python-modules/pep8-naming/default.nix
index 17f0146c72b7..6fabf507a2d0 100644
--- a/pkgs/development/python-modules/pep8-naming/default.nix
+++ b/pkgs/development/python-modules/pep8-naming/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pep8-naming";
-  version = "0.15.0";
+  version = "0.15.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "PyCQA";
     repo = "pep8-naming";
     tag = version;
-    hash = "sha256-LOHPLS0BtKsocghi3K24VitlRCwyHbYZB6916i7Gj9c=";
+    hash = "sha256-swSaMOrgd6R4i92LodJVsquls9wp5ZFyzK0LNqwODoc=";
   };
 
   build-system = [ setuptools ];
