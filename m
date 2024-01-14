From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.aiotractive: 0.5.6 -> 0.5.7
Date: Sun, 14 Jan 2024 09:30:13 +0000
Message-ID: <280889.patch.9ab154949f58@nixpkgs.nixlore.dev>
In-Reply-To: <280889@nixpkgs.nixlore.dev>
References: <280889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280889/commits/9ab154949f583c9926fa2ac1aa58564d7c0a4536
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhulik/aiotractive/compare/v0.5.6...v0.5.7

Changelog: https://github.com/zhulik/aiotractive/releases/tag/v0.5.7
---
 pkgs/development/python-modules/aiotractive/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiotractive/default.nix b/pkgs/development/python-modules/aiotractive/default.nix
index 08fba4272c87..6eca100d507a 100644
--- a/pkgs/development/python-modules/aiotractive/default.nix
+++ b/pkgs/development/python-modules/aiotractive/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "aiotractive";
-  version = "0.5.6";
+  version = "0.5.7";
   format = "setuptools";
   disabled = pythonOlder "3.7";
 
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "zhulik";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-jJw1L1++Z/r+E12tA6zoyyy4MmTpaaVVzKwfI6xcDBQ=";
+    hash = "sha256-fIdIFG1OpAN1R2L2RryTzYZyqGLo3tqAAkRC8UUFM4k=";
   };
 
   propagatedBuildInputs = [
