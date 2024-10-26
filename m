From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python312Packages.praw: 7.8.0 -> 7.8.1
Date: Sat, 26 Oct 2024 00:17:28 +0000
Message-ID: <351309.patch.13e65736e24f@nixpkgs.nixlore.dev>
In-Reply-To: <351309@nixpkgs.nixlore.dev>
References: <351309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351309/commits/13e65736e24f093bdaff7561a058bf6a853e9235
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/praw-dev/praw/compare/refs/tags/v7.8.0...v7.8.1

Changelog: https://github.com/praw-dev/praw/blob/v7.8.1/CHANGES.rst
---
 pkgs/development/python-modules/praw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
index c2e34a316578..cab8bc38092f 100644
--- a/pkgs/development/python-modules/praw/default.nix
+++ b/pkgs/development/python-modules/praw/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "praw";
-  version = "7.8.0";
+  version = "7.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "praw-dev";
     repo = "praw";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oJkpFGJswG//5dnfdwkUdAkn8FOuqT/tDoTT5UncOGA=";
+    hash = "sha256-jxF7rlMwKIKwyYv35vYWAdtClsVhnIkywoyMQeggGBc=";
   };
 
   build-system = [ flit-core ];
