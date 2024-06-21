From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python312Packages.photutils: init at 1.12.0
Date: Fri, 21 Jun 2024 10:29:52 +0000
Message-ID: <321474.patch.c592ae6a07a0@nixpkgs.nixlore.dev>
In-Reply-To: <321474@nixpkgs.nixlore.dev>
References: <321474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321474/commits/c592ae6a07a0621df43d70391ebbc1cd171726a4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Astropy package for source detection and photometry

https://github.com/astropy/photutils
---
 pkgs/development/python-modules/photutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index 6b0345215246..091e9cfd9741 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     substituteInPlace pyproject.toml \
       --replace-fail "'numpy>=2.0.0rc1'," ""
   '';
-  
+
   build-system = [
     setuptools
     setuptools-scm
@@ -74,7 +74,7 @@ buildPythonPackage rec {
     ];
   };
 
-  # With 1.12.0 tests have issues importing modules 
+  # With 1.12.0 tests have issues importing modules
   doCheck = false;
 
   pythonImportsCheck = [ "photutils" ];
