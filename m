From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python312Packages.anthropic: format with nixfmt
Date: Mon, 29 Apr 2024 08:20:29 +0000
Message-ID: <307684.patch.a3e549cec115@nixpkgs.nixlore.dev>
In-Reply-To: <307684@nixpkgs.nixlore.dev>
References: <307684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307684/commits/a3e549cec115ab653ab7a5034bc5f8f8f248b15e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anthropic/default.nix      | 41 +++++++++----------
 1 file changed, 20 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/anthropic/default.nix b/pkgs/development/python-modules/anthropic/default.nix
index b5605dfea503..5eef6a51010a 100644
--- a/pkgs/development/python-modules/anthropic/default.nix
+++ b/pkgs/development/python-modules/anthropic/default.nix
@@ -1,21 +1,22 @@
-{ lib
-, anyio
-, buildPythonPackage
-, dirty-equals
-, distro
-, fetchFromGitHub
-, google-auth
-, hatch-fancy-pypi-readme
-, hatchling
-, httpx
-, pydantic
-, pytest-asyncio
-, pytestCheckHook
-, pythonOlder
-, respx
-, sniffio
-, tokenizers
-, typing-extensions
+{
+  lib,
+  anyio,
+  buildPythonPackage,
+  dirty-equals,
+  distro,
+  fetchFromGitHub,
+  google-auth,
+  hatch-fancy-pypi-readme,
+  hatchling,
+  httpx,
+  pydantic,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  respx,
+  sniffio,
+  tokenizers,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
@@ -58,9 +59,7 @@ buildPythonPackage rec {
     respx
   ];
 
-  pythonImportsCheck = [
-    "anthropic"
-  ];
+  pythonImportsCheck = [ "anthropic" ];
 
   disabledTests = [
     # Test require network access
