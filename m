From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.portion: 2.5.0 -> 2.6.0
Date: Thu, 17 Oct 2024 11:26:57 +0000
Message-ID: <349263.patch.ddbd7b7c58b2@nixpkgs.nixlore.dev>
In-Reply-To: <349263@nixpkgs.nixlore.dev>
References: <349263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349263/commits/ddbd7b7c58b2c1340905ab142206159bfc49f179
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandreDecan/portion/compare/refs/tags/2.5.0...2.6.0

Changelog: https://github.com/AlexandreDecan/portion/blob/refs/tags/2.6.0/CHANGELOG.md
---
 pkgs/development/python-modules/portion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/portion/default.nix b/pkgs/development/python-modules/portion/default.nix
index 6af448dccd05..f609b6040ea3 100644
--- a/pkgs/development/python-modules/portion/default.nix
+++ b/pkgs/development/python-modules/portion/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "portion";
-  version = "2.5.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AlexandreDecan";
     repo = "portion";
     rev = "refs/tags/${version}";
-    hash = "sha256-sNOieFenrWh6iDXCyCBedx+qIsS+daAr+WVBpkc8yVQ=";
+    hash = "sha256-TBCnlkGZZ/3tWEojxDGNYcXtYHhrooJkaWBsRkadXEE=";
   };
 
   build-system = [ setuptools ];
