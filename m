From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyelftools: 0.31 -> 0.32
Date: Thu, 06 Mar 2025 10:59:19 +0000
Message-ID: <387564.patch.caf564e111ee@nixpkgs.nixlore.dev>
In-Reply-To: <387564@nixpkgs.nixlore.dev>
References: <387564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387564/commits/caf564e111ee536afa9b016fcee62c2e92633f2b
X-GitHub-Login: fabaff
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
