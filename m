From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] python313Packages.atopile: 0.4.1 -> 0.6.0
Date: Wed, 26 Mar 2025 01:31:25 +0000
Message-ID: <393261.patch.152e01c131bf@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/152e01c131bfd8ac13c2c7aed9499893d89bcc2e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:
- https://github.com/atopile/atopile/releases/tag/v0.5.0
- https://github.com/atopile/atopile/releases/tag/v0.5.1
- https://github.com/atopile/atopile/releases/tag/v0.6.0
---
 pkgs/development/python-modules/atopile/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
index c7aba8d9a238..d1229978ae0d 100644
--- a/pkgs/development/python-modules/atopile/default.nix
+++ b/pkgs/development/python-modules/atopile/default.nix
@@ -54,7 +54,7 @@
 
 buildPythonPackage rec {
   pname = "atopile";
-  version = "0.4.1";
+  version = "0.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -63,7 +63,7 @@ buildPythonPackage rec {
     owner = "atopile";
     repo = "atopile";
     tag = "v${version}";
-    hash = "sha256-N8tFD1tl1Vnn0nrQEWdE/vuJHbuSguRYg+oH7QH1m48=";
+    hash = "sha256-DdHS4VynQzabKGcQZdgpTqiiT8HREwq5cEVoiQS4GzM=";
   };
 
   build-system = [
@@ -117,6 +117,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "black"
+    "rich"
     "psutil"
   ];
 
