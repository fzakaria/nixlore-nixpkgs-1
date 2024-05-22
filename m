From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.time-machine: 2.13.0 -> 2.14.1
Date: Wed, 22 May 2024 22:17:17 +0000
Message-ID: <313808.patch.af29dc7d20f1@nixpkgs.nixlore.dev>
In-Reply-To: <313808@nixpkgs.nixlore.dev>
References: <313808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313808/commits/af29dc7d20f1bc6f538865483ceccdaa681db5ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adamchainz/time-machine/compare/2.13.0...2.14.1

Changelog: https://github.com/adamchainz/time-machine/blob/2.14.1/CHANGELOG.rst
---
 pkgs/development/python-modules/time-machine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/time-machine/default.nix b/pkgs/development/python-modules/time-machine/default.nix
index 8d2490f428e0..ccb3cac8f06f 100644
--- a/pkgs/development/python-modules/time-machine/default.nix
+++ b/pkgs/development/python-modules/time-machine/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "time-machine";
-  version = "2.13.0";
+  version = "2.14.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "adamchainz";
     repo = pname;
     rev = version;
-    hash = "sha256-SjenPLLr4JoWK5HAokwgW+bw3mfAZiuDb1N7Za5wtrw=";
+    hash = "sha256-NBqcVjZs2R5IWnwlEg26V3gBQVUDdM2ZIK7DMg372G4=";
   };
 
   nativeBuildInputs = [ setuptools ];
