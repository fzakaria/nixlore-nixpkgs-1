From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyopencl: 2024.2.7 -> 2024.3
Date: Fri, 18 Oct 2024 21:27:08 +0000
Message-ID: <349637.patch.1287aeaf0ff1@nixpkgs.nixlore.dev>
In-Reply-To: <349637@nixpkgs.nixlore.dev>
References: <349637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349637/commits/1287aeaf0ff112016acb8aa3eb8939ec5196793f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/inducer/pyopencl/compare/refs/tags/v2024.2.7...v2024.3

Changelog: https://github.com/inducer/pyopencl/releases/tag/v2024.3
---
 pkgs/development/python-modules/pyopencl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index edf4a4bfe7a2..3af43a63a73c 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -31,7 +31,7 @@ let
 in
 buildPythonPackage rec {
   pname = "pyopencl";
-  version = "2024.2.7";
+  version = "2024.3";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     repo = "pyopencl";
     rev = "refs/tags/v${version}";
     fetchSubmodules = true;
-    hash = "sha256-VeaEDYnGfMYf9/WqMIZ9g4KounD48eWF3Romt79RMEQ=";
+    hash = "sha256-HE7dARgKnZxqjAXX4iI1ml0N2BalyTo+ZAzjC2ThEN8=";
   };
 
   build-system = [
