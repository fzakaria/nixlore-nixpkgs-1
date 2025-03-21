From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.dsnap: 1.0.0 -> 1.0.1
Date: Fri, 21 Mar 2025 08:28:06 +0000
Message-ID: <391770.patch.62c041c5cb1c@nixpkgs.nixlore.dev>
In-Reply-To: <391770@nixpkgs.nixlore.dev>
References: <391770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391770/commits/62c041c5cb1c4b5215a602aabe7a05f0d617c091
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RhinoSecurityLabs/dsnap/compare/refs/tags/v1.0.0...v1.0.1

Changelog: https://github.com/RhinoSecurityLabs/dsnap/releases/tag/v1.0.1
---
 pkgs/development/python-modules/dsnap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dsnap/default.nix b/pkgs/development/python-modules/dsnap/default.nix
index 3eae904c2314..53f1d4319ca6 100644
--- a/pkgs/development/python-modules/dsnap/default.nix
+++ b/pkgs/development/python-modules/dsnap/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "dsnap";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "RhinoSecurityLabs";
     repo = "dsnap";
     tag = "v${version}";
-    hash = "sha256-yKch+tKjFhvZfzloazMH378dkERF8gnZEX1Som+d670=";
+    hash = "sha256-h5zeyfkBoHnvjqHYahDXEEbGdmMti2Y56R/8OKyxOOM=";
   };
 
   postPatch = ''
