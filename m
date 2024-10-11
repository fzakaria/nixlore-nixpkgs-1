From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.ifcopenshell: 0.7.0 -> 0.8.0
Date: Fri, 11 Oct 2024 11:58:42 +0000
Message-ID: <347916.patch.a516e8d5cfb0@nixpkgs.nixlore.dev>
In-Reply-To: <347916@nixpkgs.nixlore.dev>
References: <347916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347916/commits/a516e8d5cfb03370537cef23b7add5773eef1ff1
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ifcopenshell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
index 9feccf84613e..80acaeb1f10d 100644
--- a/pkgs/development/python-modules/ifcopenshell/default.nix
+++ b/pkgs/development/python-modules/ifcopenshell/default.nix
@@ -54,7 +54,7 @@ let
 in
 buildPythonPackage rec {
   pname = "ifcopenshell";
-  version = "0.7.10";
+  version = "0.8.0";
   pyproject = false;
 
   src = fetchFromGitHub {
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     repo = "IfcOpenShell";
     rev = "refs/tags/ifcopenshell-python-${version}";
     fetchSubmodules = true;
-    hash = "sha256-cRzv07T5VN5aTjMtAlLGbvI3c4SL0lfzCn/W6f/vdBY=";
+    hash = "sha256-tnj14lBEkUZNDM9J1sRhNA7OkWTWa5JPTSF8hui3q7k=";
   };
 
   nativeBuildInputs = [
