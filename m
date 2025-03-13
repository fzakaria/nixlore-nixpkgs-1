From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] python313Packages.pyelftools: 0.31 -> 0.32
Date: Thu, 13 Mar 2025 18:13:22 +0000
Message-ID: <389579.patch.bb597aa10a6c@nixpkgs.nixlore.dev>
In-Reply-To: <389579@nixpkgs.nixlore.dev>
References: <389579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389579/commits/bb597aa10a6c206f385a4bbb2a0a0e6e9778aeff
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eliben/pyelftools/compare/refs/tags/v0.31...v0.32

Changelog: https://github.com/eliben/pyelftools/blob/v0.32/CHANGES
---
 pkgs/development/python-modules/pyelftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
index 783951abde8b..e4ec7a9b55d0 100644
--- a/pkgs/development/python-modules/pyelftools/default.nix
+++ b/pkgs/development/python-modules/pyelftools/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pyelftools";
-  version = "0.31";
+  version = "0.32";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "eliben";
     repo = "pyelftools";
     tag = "v${version}";
-    hash = "sha256-kX89fMXqrEvhMAAjqKHzHmrYizKBt1uCWMOJtFNNhy4=";
+    hash = "sha256-58Twjf7ECOPynQ5KPCTDQWdD3nb7ADJZISozWGRGoXM=";
   };
 
   build-system = [ setuptools ];
