From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pwlf: 2.4.0 -> 2.5.0
Date: Sun, 23 Feb 2025 19:48:44 +0000
Message-ID: <384594.patch.d217eb6c68de@nixpkgs.nixlore.dev>
In-Reply-To: <384594@nixpkgs.nixlore.dev>
References: <384594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384594/commits/d217eb6c68ded7dc0c9e793c1416f6293fd41f01
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/refs/tags/v2.4.0...v2.5.0

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/refs/tags/v2.5.0/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 2e6e4ca8e361..65641470d6f7 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pwlf";
-  version = "2.4.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${version}";
-    hash = "sha256-TamFg+bX8QPRjY0HdrYviJRP8VwM7ucDFE2eZz5xNr0=";
+    hash = "sha256-3eeVFXmdbuAYVTl3iK58LXfe+ZOx+mt5GzWLxsvTfEI=";
   };
 
   nativeBuildInputs = [
