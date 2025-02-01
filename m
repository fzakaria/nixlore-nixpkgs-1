From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiohomeconnect: 0.11.4 -> 0.12.2
Date: Sat, 01 Feb 2025 10:36:11 +0000
Message-ID: <378504.patch.671af84d57ed@nixpkgs.nixlore.dev>
In-Reply-To: <378504@nixpkgs.nixlore.dev>
References: <378504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378504/commits/671af84d57ed81377f4f5b431539b4b8e0848908
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MartinHjelmare/aiohomeconnect/compare/refs/tags/v0.11.4...v0.12.2

Changelog: https://github.com/MartinHjelmare/aiohomeconnect/blob/refs/tags/v0.12.2/CHANGELOG.md
---
 pkgs/development/python-modules/aiohomeconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomeconnect/default.nix b/pkgs/development/python-modules/aiohomeconnect/default.nix
index e2ed0f5b81de..07de0cb1f451 100644
--- a/pkgs/development/python-modules/aiohomeconnect/default.nix
+++ b/pkgs/development/python-modules/aiohomeconnect/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aiohomeconnect";
-  version = "0.11.4";
+  version = "0.12.2";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "MartinHjelmare";
     repo = "aiohomeconnect";
     tag = "v${version}";
-    hash = "sha256-feAjp1DjZeNTOf0lWN23pap7oDiqSx0v6tf6uIVf1fU=";
+    hash = "sha256-wOtvKA1Tf7Dsmvb0qmbXH47ZTlMowGxj458+QY7RJjo=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
