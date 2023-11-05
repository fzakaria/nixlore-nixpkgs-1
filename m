From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.zeroconf: 0.120.0 -> 0.122.3
Date: Sun, 05 Nov 2023 09:55:02 +0000
Message-ID: <265608.patch.10a8e6a7d284@nixpkgs.nixlore.dev>
In-Reply-To: <265608@nixpkgs.nixlore.dev>
References: <265608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265608/commits/10a8e6a7d28423b2ea708706c25c95b5ba671aea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.120.0...0.122.3

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.122.3
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 55d7f0be2bf9..d8afccc237ef 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.120.0";
+  version = "0.122.3";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-z1hAADRlbcl0Di8QEKmE1sAYn1iEES3Q56Wb2C7mYtA=";
+    hash = "sha256-e0Mi/D0s5kZ2s9fcUGaIMgfbMkbEDoMuCuZoJhwnut8=";
   };
 
   nativeBuildInputs = [
