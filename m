From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tree-sitter: 0.24.0-unstable-2025-06-02 -> 0.25.0
Date: Tue, 15 Jul 2025 13:46:18 +0000
Message-ID: <425432.patch.b60d8f2cd553@nixpkgs.nixlore.dev>
In-Reply-To: <425432@nixpkgs.nixlore.dev>
References: <425432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425432/commits/b60d8f2cd55378d46955440a4e2d5c8251e9d7d8
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tree-sitter/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 19f839ffcb61..ab6fa7242cdb 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter";
-  version = "0.24.0-unstable-2025-06-02";
+  version = "0.25.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -23,8 +23,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "py-tree-sitter";
-    rev = "9c78f3b8d10f81b97fbb2181c9333323d6375480";
-    hash = "sha256-jPqTraGrYFXBlci4Zaleyp/NTQhvuI39tYWRckjnV2E=";
+    tag = "v${version}";
+    hash = "sha256-qPKo/LaOd61XHxFxNkALfOAMV6cKwev+MmjPTTPXKHQ=";
     fetchSubmodules = true;
   };
 
