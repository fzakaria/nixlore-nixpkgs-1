From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] python311Packages.summarytools: remove pytestCheckHook
Date: Mon, 27 May 2024 22:57:21 +0000
Message-ID: <315204.patch.f993429d0c4e@nixpkgs.nixlore.dev>
In-Reply-To: <315204@nixpkgs.nixlore.dev>
References: <315204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315204/commits/f993429d0c4e17e6f949cfb0bf5e3d890cf76f01
X-GitHub-Login: pbsds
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
