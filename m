From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.amaranth: 0.5.4 -> 0.5.5
Date: Wed, 14 May 2025 18:51:05 +0000
Message-ID: <407115.patch.8d16bca519f4@nixpkgs.nixlore.dev>
In-Reply-To: <407115@nixpkgs.nixlore.dev>
References: <407115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407115/commits/8d16bca519f4a7a6a7249b8524ad8a2a8e4f1ad1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/amaranth-lang/amaranth/blob/v0.5.5/docs/changes.rst
---
 pkgs/development/python-modules/amaranth/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
index 096505a690d3..7414f05469eb 100644
--- a/pkgs/development/python-modules/amaranth/default.nix
+++ b/pkgs/development/python-modules/amaranth/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "amaranth";
-  version = "0.5.4";
+  version = "0.5.5";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "amaranth-lang";
     repo = "amaranth";
     tag = "v${version}";
-    hash = "sha256-e4htbNq6OCy8ZTS1UnucbU987reukP4J1CbWhT39K6E=";
+    hash = "sha256-QPohF7padREhx3M5UoedimaPNUnQtMMT62pANzybomE=";
   };
 
   postPatch = ''
@@ -75,7 +75,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Modern hardware definition language and toolchain based on Python";
     homepage = "https://amaranth-lang.org/docs/amaranth";
-    changelog = "https://github.com/amaranth-lang/amaranth/blob/v${version}/docs/changes.rst";
+    changelog = "https://github.com/amaranth-lang/amaranth/blob/${src.tag}/docs/changes.rst";
     license = licenses.bsd2;
     maintainers = with maintainers; [
       thoughtpolice
