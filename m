From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iterfzf: 1.4.0.60.2 -> 1.5.0.60.2
Date: Fri, 07 Mar 2025 10:26:27 +0000
Message-ID: <387852.patch.69480c5f6dc2@nixpkgs.nixlore.dev>
In-Reply-To: <387852@nixpkgs.nixlore.dev>
References: <387852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387852/commits/69480c5f6dc20b11213ec67459400f0a9acbab65
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dahlia/iterfzf/compare/refs/tags/1.4.0.60.2...1.5.0.60.2

Changelog: https://github.com/dahlia/iterfzf/releases/tag/1.5.0.60.2
---
 pkgs/development/python-modules/iterfzf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
index 4d2a08c8e304..9c06b996e040 100644
--- a/pkgs/development/python-modules/iterfzf/default.nix
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "iterfzf";
-  version = "1.4.0.60.2";
+  version = "1.5.0.60.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "dahlia";
     repo = "iterfzf";
     tag = version;
-    hash = "sha256-/9nEux//IaTFjiOqHBDXxURT/fyDS7ksdVPhsvUijpU=";
+    hash = "sha256-9WN49tY9wWBVQGXCpvNQlRaRCZWSfV4xrZPoIOVjK9g=";
   };
 
   postPatch = ''
