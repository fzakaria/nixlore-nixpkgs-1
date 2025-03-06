From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.slicedimage: fix typo in comment
Date: Thu, 06 Mar 2025 17:44:22 +0000
Message-ID: <387665.patch.3468e65b0792@nixpkgs.nixlore.dev>
In-Reply-To: <387665@nixpkgs.nixlore.dev>
References: <387665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387665/commits/3468e65b0792589433ec58958e24755a52b1bbf3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slicedimage/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/slicedimage/default.nix b/pkgs/development/python-modules/slicedimage/default.nix
index 8c7b0e242ce4..2cb4d91cc693 100644
--- a/pkgs/development/python-modules/slicedimage/default.nix
+++ b/pkgs/development/python-modules/slicedimage/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # Ignore tests which require setup, check again if disabledTestFiles can be used
+  # Ignore tests which require setup, check again if disabledTestPaths can be used
   pytestFlagsArray = [ "--ignore tests/io_" ];
 
   pythonImportsCheck = [ "slicedimage" ];
