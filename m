From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.pysmlight: 0.6.2 -> 0.6.3
Date: Fri, 11 Dec 2026 15:52:21 +0000
Message-ID: <600860.patch.960c3a85b9b9@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/960c3a85b9b9694f04114e03f36569601b6cd586
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/smlight-tech/pysmlight/compare/v0.6.2...v0.6.3

Changelog: https://github.com/smlight-tech/pysmlight/releases/tag/v0.6.3
---
 pkgs/development/python-modules/pysmlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysmlight/default.nix b/pkgs/development/python-modules/pysmlight/default.nix
index e1dddb149d9a..6b5943878b46 100644
--- a/pkgs/development/python-modules/pysmlight/default.nix
+++ b/pkgs/development/python-modules/pysmlight/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pysmlight";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smlight-tech";
     repo = "pysmlight";
     tag = "v${version}";
-    hash = "sha256-Gd11CP5wJME21Xpv8cSQyurZvY7pRtehIaPUHwloBnE=";
+    hash = "sha256-p+FDfrg+47PAR+DVtJZHe38Fsc2zjMfuMR9EWUc0FOs=";
   };
 
   build-system = [
