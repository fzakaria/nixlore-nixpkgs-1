From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.generic: 1.1.3 -> 1.1.4
Date: Sun, 23 Mar 2025 13:15:51 +0000
Message-ID: <392369.patch.7acf585179a7@nixpkgs.nixlore.dev>
In-Reply-To: <392369@nixpkgs.nixlore.dev>
References: <392369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392369/commits/7acf585179a75d8ef6661690d0d53f71269b218e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gaphor/generic/releases/tag/1.1.4
---
 pkgs/development/python-modules/generic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index c9bd2b520c3b..e894bb91bb54 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "generic";
-  version = "1.1.3";
+  version = "1.1.4";
   disabled = pythonOlder "3.7";
 
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-d4+CRv1uecIdS4t23cAI34s/PdIFYNQXfABuRWjzCUQ=";
+    hash = "sha256-3QcFbbWgCJcL37MwiK1Sv7LG6N60zsw93CupD4Xzp/w=";
   };
 
   nativeBuildInputs = [ poetry-core ];
