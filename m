From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysuezv2: 2.0.3 -> 2.0.4
Date: Fri, 07 Mar 2025 16:45:33 +0000
Message-ID: <387954.patch.fe36d1e37838@nixpkgs.nixlore.dev>
In-Reply-To: <387954@nixpkgs.nixlore.dev>
References: <387954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387954/commits/fe36d1e378384c29f94a8ad2925b9b5134d45fd3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jb101010-2/pySuez/compare/refs/tags/2.0.3...2.0.4

Changelog: https://github.com/jb101010-2/pySuez/releases/tag/2.0.4
---
 pkgs/development/python-modules/pysuezv2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysuezv2/default.nix b/pkgs/development/python-modules/pysuezv2/default.nix
index 9f24a7765b47..fb5a0cc45c5c 100644
--- a/pkgs/development/python-modules/pysuezv2/default.nix
+++ b/pkgs/development/python-modules/pysuezv2/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pysuezv2";
-  version = "2.0.3";
+  version = "2.0.4";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "jb101010-2";
     repo = "pySuez";
     tag = version;
-    hash = "sha256-D/XsJL393fDIKMB1Wyzods5hLsdU3Qgq8T5aTJ3SLrM=";
+    hash = "sha256-/VgZjYWMvZYXAvt14VABKXp8Ok8EpxDsMqPl8lmUCq8=";
   };
 
   build-system = [ hatchling ];
