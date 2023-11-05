From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.zeroconf: 0.122.3 -> 0.123.0
Date: Sun, 05 Nov 2023 09:55:03 +0000
Message-ID: <265608.patch.03d5e658acd5@nixpkgs.nixlore.dev>
In-Reply-To: <265608@nixpkgs.nixlore.dev>
References: <265608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265608/commits/03d5e658acd58236746c4a3544cce258a2b780cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.122.3...0.123.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.123.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index d8afccc237ef..705542d99491 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.122.3";
+  version = "0.123.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-e0Mi/D0s5kZ2s9fcUGaIMgfbMkbEDoMuCuZoJhwnut8=";
+    hash = "sha256-MtPnwBUxabkDBkcr1k8GutC0Nj61vG6Qk5lrkxq64Lg=";
   };
 
   nativeBuildInputs = [
