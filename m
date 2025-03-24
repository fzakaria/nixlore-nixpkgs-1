From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.awkward: 2.8.0 -> 2.8.1
Date: Mon, 24 Mar 2025 23:35:09 +0000
Message-ID: <392908.patch.22a83fe38120@nixpkgs.nixlore.dev>
In-Reply-To: <392908@nixpkgs.nixlore.dev>
References: <392908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392908/commits/22a83fe3812028fd4d6bd7294aa6ebb2526a98d7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/awkward/compare/refs/tags/v2.8.0...v2.8.1

Changelog: https://github.com/scikit-hep/awkward/releases/tag/v2.8.1
---
 pkgs/development/python-modules/awkward/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index f9e5498ebc2a..2dbd7ed3422d 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -20,19 +20,18 @@
   pyarrow,
   pytest-xdist,
   pytestCheckHook,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
   pname = "awkward";
-  version = "2.8.0";
+  version = "2.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "awkward";
     tag = "v${version}";
-    hash = "sha256-dr8DUY6T6fvtMASdM9U+XQN0dVP8AKvwa1gwHfOz3Dw=";
+    hash = "sha256-37yUZSD9c92ydjjt5Z7KnUzfSMAQM37Ah4WGp9HWiDs=";
   };
 
   build-system = [
