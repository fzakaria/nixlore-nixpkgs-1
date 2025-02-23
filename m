From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pwlf: 2.5.0 -> 2.5.1
Date: Sun, 23 Feb 2025 19:48:46 +0000
Message-ID: <384594.patch.1264e5b58066@nixpkgs.nixlore.dev>
In-Reply-To: <384594@nixpkgs.nixlore.dev>
References: <384594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384594/commits/1264e5b5806636cd9fc3c46240b88134115e00e7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes upstream failure reported here:

https://github.com/NixOS/nixpkgs/pull/384594#issuecomment-2677114414

Diff: https://github.com/cjekel/piecewise_linear_fit_py/compare/refs/tags/v2.5.0...v2.5.1

Changelog: https://github.com/cjekel/piecewise_linear_fit_py/blob/refs/tags/v2.5.1/CHANGELOG.md
---
 pkgs/development/python-modules/pwlf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 287068d7e78d..29bb30cda5db 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pwlf";
-  version = "2.5.0";
+  version = "2.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
     tag = "v${version}";
-    hash = "sha256-3eeVFXmdbuAYVTl3iK58LXfe+ZOx+mt5GzWLxsvTfEI=";
+    hash = "sha256-tUJSVMhnUdqpbiKzrpznCEgaGHGOLylFm6DzNTnvnQQ=";
   };
 
   nativeBuildInputs = [
