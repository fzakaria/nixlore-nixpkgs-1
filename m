From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] pythonPackages.openai: 1.13.3 -> 1.14.3
Date: Sat, 23 Mar 2024 23:21:19 +0000
Message-ID: <298486.patch.83f607109c4a@nixpkgs.nixlore.dev>
In-Reply-To: <298486@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486/commits/83f607109c4a11e16f46e1fdaa4d3dc99d213c7c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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
