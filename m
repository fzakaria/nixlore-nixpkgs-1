From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.youtokentome: 1.0.6 -> 1.0.7
Date: Sat, 28 Jun 2025 20:45:14 +0000
Message-ID: <420841.patch.4a98369af06c@nixpkgs.nixlore.dev>
In-Reply-To: <420841@nixpkgs.nixlore.dev>
References: <420841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420841/commits/4a98369af06c687f3e7dcc895d40ac751d5f7878
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/VKCOM/YouTokenToMe/compare/refs/tags/v1.0.6...refs/tags/v1.0.7

Changelog: https://github.com/VKCOM/YouTokenToMe/releases/tag/v1.0.7
---
 pkgs/development/python-modules/youtokentome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/youtokentome/default.nix b/pkgs/development/python-modules/youtokentome/default.nix
index f6e15c2dba44..4de082609de1 100644
--- a/pkgs/development/python-modules/youtokentome/default.nix
+++ b/pkgs/development/python-modules/youtokentome/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "youtokentome";
-  version = "1.0.6";
+  version = "1.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "VKCOM";
     repo = "YouTokenToMe";
     tag = "v${version}";
-    hash = "sha256-IFZS4jSi4yMzI7VbOPHI3KFZu5tjPjfQDPY7e1qbKAM=";
+    hash = "sha256-+GI752Ih7Ou1wyChR2y80BJmeTYdHWLPX6A1lvMyLGU=";
   };
 
   nativeBuildInputs = [
