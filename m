From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.asdf-coordinates-schemas: 0.3.0 -> 0.4.0
Date: Thu, 29 May 2025 08:55:09 +0000
Message-ID: <412012.patch.4ec7ce714267@nixpkgs.nixlore.dev>
In-Reply-To: <412012@nixpkgs.nixlore.dev>
References: <412012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412012/commits/4ec7ce714267f0ea27d5c0dff73a2d6e0692d5bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asdf-format/asdf-coordinates-schemas/compare/refs/tags/0.3.0...refs/tags/0.4.0

Changelog: https://github.com/asdf-format/asdf-coordinates-schemas/blob/0.4.0/CHANGES.rst
---
 .../python-modules/asdf-coordinates-schemas/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix b/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
index ee9562e96624..0a7505db1801 100644
--- a/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
+++ b/pkgs/development/python-modules/asdf-coordinates-schemas/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "asdf-coordinates-schemas";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "asdf-format";
     repo = "asdf-coordinates-schemas";
     tag = version;
-    hash = "sha256-LuC0m25OqQwivK/Z3OfoCtdhBV87rk16XrkJxUxG07o=";
+    hash = "sha256-ZE86W93PzKWdLrI+LNvxzrwMjOTy1fBV2AVJAaFWDMo=";
   };
 
   build-system = [
