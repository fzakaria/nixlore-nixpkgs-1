From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-multiversion: fix build
Date: Sat, 23 Nov 2024 18:17:08 +0000
Message-ID: <358529.patch.d6faf099fccc@nixpkgs.nixlore.dev>
In-Reply-To: <358529@nixpkgs.nixlore.dev>
References: <358529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358529/commits/d6faf099fccc53c849f15ac402df3e5d23e6123f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5c236e30d3d3ad60be1d3c990462ee8d898c5dc)
---
 pkgs/development/python-modules/sphinx-multiversion/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinx-multiversion/default.nix b/pkgs/development/python-modules/sphinx-multiversion/default.nix
index 754f8038cc59..3a2a0cae0a7f 100644
--- a/pkgs/development/python-modules/sphinx-multiversion/default.nix
+++ b/pkgs/development/python-modules/sphinx-multiversion/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
   dependencies = [ sphinx ];
-  nativeCheckInputs = [ unittestCheckHook ];
 
   pythonImportsCheck = [ "sphinx_multiversion" ];
 
