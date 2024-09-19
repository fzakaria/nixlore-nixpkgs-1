From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python311Packages.summarytools: remove pytestCheckHook
Date: Thu, 19 Sep 2024 03:43:39 +0000
Message-ID: <342949.patch.f993429d0c4e@nixpkgs.nixlore.dev>
In-Reply-To: <342949@nixpkgs.nixlore.dev>
References: <342949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342949/commits/f993429d0c4e17e6f949cfb0bf5e3d890cf76f01
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are no tests upstream
---
 pkgs/development/python-modules/summarytools/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/summarytools/default.nix b/pkgs/development/python-modules/summarytools/default.nix
index 58457768fe0e..40b5359cb35e 100644
--- a/pkgs/development/python-modules/summarytools/default.nix
+++ b/pkgs/development/python-modules/summarytools/default.nix
@@ -8,7 +8,6 @@
   matplotlib,
   numpy,
   pandas,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -32,8 +31,6 @@ buildPythonPackage rec {
     pandas
   ];
 
-  nativeCheckImports = [ pytestCheckHook ];
-
   pythonImportsCheck = [ "summarytools" ];
 
   meta = with lib; {
