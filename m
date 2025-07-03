From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flowmc: 0.4.4 -> 0.4.5
Date: Thu, 03 Jul 2025 20:06:21 +0000
Message-ID: <422193.patch.81124a732346@nixpkgs.nixlore.dev>
In-Reply-To: <422193@nixpkgs.nixlore.dev>
References: <422193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422193/commits/81124a7323468a7db9b9eabfcd6332ae310da30c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kazewong/flowMC/compare/refs/tags/flowMC-0.4.4...flowMC-0.4.5

Changelog: https://github.com/kazewong/flowMC/releases/tag/flowMC-0.4.5
---
 pkgs/development/python-modules/flowmc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flowmc/default.nix b/pkgs/development/python-modules/flowmc/default.nix
index 2ae8cfbb2fdb..5b49126b994e 100644
--- a/pkgs/development/python-modules/flowmc/default.nix
+++ b/pkgs/development/python-modules/flowmc/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "flowmc";
-  version = "0.4.4";
+  version = "0.4.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kazewong";
     repo = "flowMC";
     tag = "flowMC-${version}";
-    hash = "sha256-hyrsL8agY+bNcRcEmgEtv97cFROgeLFxxtKTfx0HoH8=";
+    hash = "sha256-D3K9cvmUvwsVAjvXdSDgYlqrzTYXVlSVQbfx7TANz8A=";
   };
 
   build-system = [ hatchling ];
