From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python311Packages.superqt: format with nixfmt
Date: Thu, 09 May 2024 15:57:06 +0000
Message-ID: <310365.patch.9343603eae4f@nixpkgs.nixlore.dev>
In-Reply-To: <310365@nixpkgs.nixlore.dev>
References: <310365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310365/commits/9343603eae4fa57a3547dc6714528eba9da23e28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/superqt/default.nix        | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
index e7c3aaa04589..a7a585d97c56 100644
--- a/pkgs/development/python-modules/superqt/default.nix
+++ b/pkgs/development/python-modules/superqt/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, setuptools-scm
-, pyqt5
-, qtpy
-, typing-extensions
-, pytestCheckHook
-, pygments
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools-scm,
+  pyqt5,
+  qtpy,
+  typing-extensions,
+  pytestCheckHook,
+  pygments,
 }:
 
 buildPythonPackage rec {
   pname = "superqt";
-  version = "0.3.8";
+  version = "0.6.5";
   format = "pyproject";
 
   src = fetchFromGitHub {
