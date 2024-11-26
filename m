From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stookwijzer: 1.5.0 -> 1.5.1
Date: Tue, 26 Nov 2024 23:21:03 +0000
Message-ID: <359463.patch.a37f86de8afd@nixpkgs.nixlore.dev>
In-Reply-To: <359463@nixpkgs.nixlore.dev>
References: <359463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359463/commits/a37f86de8afd23de002e770ad21d247a847a48be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwestenberg/stookwijzer/compare/refs/tags/v1.5.0...v1.5.1

Changelog: https://github.com/fwestenberg/stookwijzer/releases/tag/v1.5.1
---
 pkgs/development/python-modules/stookwijzer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stookwijzer/default.nix b/pkgs/development/python-modules/stookwijzer/default.nix
index 9da9317464f8..d3db00682923 100644
--- a/pkgs/development/python-modules/stookwijzer/default.nix
+++ b/pkgs/development/python-modules/stookwijzer/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "stookwijzer";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fwestenberg";
     repo = "stookwijzer";
     rev = "refs/tags/v${version}";
-    hash = "sha256-QZyuzOAz/VAThgZdhOGeOLvC+2wtp1mgCXzIekBm/Xs=";
+    hash = "sha256-zAlHB4ZAgbUBDBQbnoSXwB+iOKeWKtkwBbA4AAyNv00=";
   };
 
   build-system = [ setuptools ];
