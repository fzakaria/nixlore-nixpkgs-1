From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.py-partiql-parser: 0.5.4 -> 0.5.6
Date: Tue, 24 Sep 2024 07:46:07 +0000
Message-ID: <344153.patch.f352d305fcf4@nixpkgs.nixlore.dev>
In-Reply-To: <344153@nixpkgs.nixlore.dev>
References: <344153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344153/commits/f352d305fcf415d043f0cd5165243097a2cec644
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmoto/py-partiql-parser/compare/refs/tags/0.5.4...0.5.6

Changelog: https://github.com/getmoto/py-partiql-parser/blob/0.5.6/CHANGELOG.md
---
 .../python-modules/py-partiql-parser/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-partiql-parser/default.nix b/pkgs/development/python-modules/py-partiql-parser/default.nix
index f3978e4fb695..ee8a95a5d375 100644
--- a/pkgs/development/python-modules/py-partiql-parser/default.nix
+++ b/pkgs/development/python-modules/py-partiql-parser/default.nix
@@ -2,15 +2,15 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatchling,
   pytestCheckHook,
   pythonOlder,
-  hatchling,
   sure,
 }:
 
 buildPythonPackage rec {
   pname = "py-partiql-parser";
-  version = "0.5.4";
+  version = "0.5.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "getmoto";
     repo = "py-partiql-parser";
     rev = "refs/tags/${version}";
-    hash = "sha256-BSqc3xibStb3J6Rua4dDp/eRD5/ns/dU1vGa4vL1Cyo=";
+    hash = "sha256-uEpgcY2bBaeFaK/0gWg1ef81FmKJy7m5G21aETW9QXU=";
   };
 
   build-system = [ hatchling ];
