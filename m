From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.color-operations: relax numpy dependency version
Date: Wed, 08 Jan 2025 11:20:54 +0000
Message-ID: <372101.patch.9e01fa2bcec4@nixpkgs.nixlore.dev>
In-Reply-To: <372101@nixpkgs.nixlore.dev>
References: <372101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372101/commits/9e01fa2bcec4a68bd04a7b5b7da3cdd60841ffd0
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/color-operations/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
index faca0ad788eb..ff2e69fc9886 100644
--- a/pkgs/development/python-modules/color-operations/default.nix
+++ b/pkgs/development/python-modules/color-operations/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
+  pythonRelaxDeps = [ "numpy" ];
+
   nativeCheckInputs = [
     colormath
     pytestCheckHook
