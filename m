From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.tuf: 3.1.0 -> 3.1.1
Date: Sun, 18 Feb 2024 09:26:42 +0000
Message-ID: <289707.patch.f65ed0925194@nixpkgs.nixlore.dev>
In-Reply-To: <289707@nixpkgs.nixlore.dev>
References: <289707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289707/commits/f65ed09251947892cefd070d6c9f6521d82c4ae6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/theupdateframework/python-tuf/compare/refs/tags/v3.1.0...v3.1.1

Changelog: https://github.com/theupdateframework/python-tuf/blob/v3.1.1/docs/CHANGELOG.md

Advisory: https://github.com/advisories/GHSA-77hh-43cm-v8j6
---
 pkgs/development/python-modules/tuf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tuf/default.nix b/pkgs/development/python-modules/tuf/default.nix
index b6965a7f42e2..9f4deed575e3 100644
--- a/pkgs/development/python-modules/tuf/default.nix
+++ b/pkgs/development/python-modules/tuf/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "tuf";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "theupdateframework";
     repo = "python-tuf";
     rev = "refs/tags/v${version}";
-    hash = "sha256-IGF/8RdX7Oxl6gdqPGN1w/6q4zaei+MnYXBZepB4KUA=";
+    hash = "sha256-HiF/b6aOhDhhQqYx/bjMXHABxmAJY4vkLlTheiL8zEo=";
   };
 
   postPatch = ''
