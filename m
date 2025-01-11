From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pwlf: 2.3.0 -> .2.4.0
Date: Sat, 11 Jan 2025 15:49:22 +0000
Message-ID: <372964.patch.302c5392f503@nixpkgs.nixlore.dev>
In-Reply-To: <372964@nixpkgs.nixlore.dev>
References: <372964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372964/commits/302c5392f503c13596ebb724cbf99531503a0915
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/refs/tags/v2.3.0...v.2.4.0

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/refs/tags/v.2.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 51de118a3d3a..8f420e45d61e 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pwlf";
-  version = "2.3.0";
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
-    tag = "v${version}";
-    hash = "sha256-FAH38mSaABdNR8lpxxA/YVo5ec2WYOMEsAQqravbM9k=";
+    tag = "v.${version}";
+    hash = "sha256-TamFg+bX8QPRjY0HdrYviJRP8VwM7ucDFE2eZz5xNr0=";
   };
 
   nativeBuildInputs = [
