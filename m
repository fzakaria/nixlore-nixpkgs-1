From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.spyder-kernels: 3.0.1 -> 3.0.2
Date: Wed, 11 Dec 2024 08:59:39 +0000
Message-ID: <364180.patch.7b19dd79f0e2@nixpkgs.nixlore.dev>
In-Reply-To: <364180@nixpkgs.nixlore.dev>
References: <364180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364180/commits/7b19dd79f0e24a18ffc7d134f27c9191db939610
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/spyder-ide/spyder-kernels/compare/refs/tags/v3.0.1...v3.0.2

Changelog: https://github.com/spyder-ide/spyder-kernels/blob/v3.0.2/CHANGELOG.md
---
 pkgs/development/python-modules/spyder-kernels/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/spyder-kernels/default.nix b/pkgs/development/python-modules/spyder-kernels/default.nix
index c0511c2fc6a7..704554c8fb72 100644
--- a/pkgs/development/python-modules/spyder-kernels/default.nix
+++ b/pkgs/development/python-modules/spyder-kernels/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "spyder-kernels";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spyder-ide";
     repo = "spyder-kernels";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-OWdm4ytF9evqMEOOASssMag6QuJq2MwqmIZ+4et5IoI=";
+    tag = "v${version}";
+    hash = "sha256-lze398ZQqI6cEu/rldPqzNQ8jrqI/ixUps/aJat7920=";
   };
 
   build-system = [ setuptools ];
