From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.plugwise: 0.37.5 -> 0.37.7
Date: Mon, 20 May 2024 14:09:21 +0000
Message-ID: <313136.patch.56f4792435c9@nixpkgs.nixlore.dev>
In-Reply-To: <313136@nixpkgs.nixlore.dev>
References: <313136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313136/commits/56f4792435c9cdaac5361b081cad5ecccfccf63f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/plugwise/python-plugwise/compare/refs/tags/v0.37.5...v0.37.7

Changelog: https://github.com/plugwise/python-plugwise/releases/tag/v0.37.7
---
 pkgs/development/python-modules/plugwise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plugwise/default.nix b/pkgs/development/python-modules/plugwise/default.nix
index 9f70d36118df..1c87ac41d2c9 100644
--- a/pkgs/development/python-modules/plugwise/default.nix
+++ b/pkgs/development/python-modules/plugwise/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "plugwise";
-  version = "0.37.5";
+  version = "0.37.7";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "plugwise";
     repo = "python-plugwise";
     rev = "refs/tags/v${version}";
-    hash = "sha256-37GnuF8Z2UC02TqP6f14qxct5QCWi+8k7KUDhd7EYRQ=";
+    hash = "sha256-6gUrFHlDqORJQluShP6zN+nTAy2DVzyGdrAW02jn6f8=";
   };
 
   postPatch = ''
