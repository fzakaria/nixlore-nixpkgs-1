From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] pythonPackages.openai: 1.13.3 -> 1.14.3
Date: Sun, 31 Mar 2024 13:53:54 +0000
Message-ID: <300481.patch.8d83d69b74f1@nixpkgs.nixlore.dev>
In-Reply-To: <300481@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481/commits/8d83d69b74f1770424f5e289ecd75ed206ba1102
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstructured-client: fixes

formatting fix
---
 pkgs/development/python-modules/openai/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix                 | 3 ---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 7c8397dc304f..73170e9c236f 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.13.3";
+  version = "1.14.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7.1";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-8SHXUrPLZ7lgvB0jqZlcvKq5Zv2d2UqXjJpgiBpR8P8=";
+    hash = "sha256-d2alP0jcpExYezSrxhT/2Dr7hylJBqNfvrXh3+MFa34=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 122241429993..f1ac08d6c2f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5844,7 +5844,6 @@ self: super: with self; {
 
   iso-639 = callPackage ../development/python-modules/iso-639 { };
 
-
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
   iso8601 = callPackage ../development/python-modules/iso8601 { };
@@ -16225,8 +16224,6 @@ self: super: with self; {
 
   unstructured = callPackage ../development/python-modules/unstructured { };
 
-  unstructured-client = callPackage ../development/python-modules/unstructured-client { };
-
   unstructured-api-tools = callPackage ../development/python-modules/unstructured-api-tools { };
 
   unstructured-client = callPackage ../development/python-modules/unstructured-client { };
