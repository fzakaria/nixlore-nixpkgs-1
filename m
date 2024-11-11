From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.psrpcore: 0.3.0 -> 0.3.1
Date: Mon, 11 Nov 2024 23:37:52 +0000
Message-ID: <355305.patch.bcaf5a6dad35@nixpkgs.nixlore.dev>
In-Reply-To: <355305@nixpkgs.nixlore.dev>
References: <355305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355305/commits/bcaf5a6dad3555170d456c0375b0f9c3c7dc11fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psrpcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psrpcore/default.nix b/pkgs/development/python-modules/psrpcore/default.nix
index 8003780b86c2..12d951f5a480 100644
--- a/pkgs/development/python-modules/psrpcore/default.nix
+++ b/pkgs/development/python-modules/psrpcore/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "psrpcore";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "jborean93";
     repo = "psrpcore";
     rev = "refs/tags/v${version}";
-    hash = "sha256-YThumRHMOTyhP6/EmNEew47v/X4Y1aYg1nvgZJz2XUg=";
+    hash = "sha256-svfqTOKKFKMphIPnvXfAbPZrp1GTV2D+33I0Rajfv1Y=";
   };
 
   build-system = [ setuptools ];
