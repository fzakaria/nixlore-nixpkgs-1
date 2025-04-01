From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.msticpy: 2.16.0 -> 2.16.1
Date: Tue, 01 Apr 2025 07:07:46 +0000
Message-ID: <395091.patch.0fbfb6e788cb@nixpkgs.nixlore.dev>
In-Reply-To: <395091@nixpkgs.nixlore.dev>
References: <395091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395091/commits/0fbfb6e788cb9b99af7f230a93a30ea0806ec570
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/msticpy/compare/refs/tags/v2.16.0...v2.16.1

Changelog: https://github.com/microsoft/msticpy/releases/tag/v2.16.1
---
 pkgs/development/python-modules/msticpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msticpy/default.nix b/pkgs/development/python-modules/msticpy/default.nix
index 9a48d42592bb..a4baed210845 100644
--- a/pkgs/development/python-modules/msticpy/default.nix
+++ b/pkgs/development/python-modules/msticpy/default.nix
@@ -50,7 +50,7 @@
 
 buildPythonPackage rec {
   pname = "msticpy";
-  version = "2.16.0";
+  version = "2.16.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     owner = "microsoft";
     repo = "msticpy";
     tag = "v${version}";
-    hash = "sha256-At7jYWrMcMVb2rWoQbtSAAqw1WRKLndPtn9qgmg03oI=";
+    hash = "sha256-bvqeH2JCUCrObQBgoD6ie2IEfH0nQAuiZoFX81+T7Gs=";
   };
 
   pythonRelaxDeps = [ "bokeh" ];
