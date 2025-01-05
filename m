From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python312Packages.fastecdsa: 2.3.2 -> 3.0.0
Date: Sun, 05 Jan 2025 14:48:15 +0000
Message-ID: <371146.patch.fbe9b094a9f9@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/fbe9b094a9f97075b45895595a87b80c666fba96
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastecdsa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastecdsa/default.nix b/pkgs/development/python-modules/fastecdsa/default.nix
index 53968a07b40b..71d0fb1f9f4e 100644
--- a/pkgs/development/python-modules/fastecdsa/default.nix
+++ b/pkgs/development/python-modules/fastecdsa/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "fastecdsa";
-  version = "2.3.2";
+  version = "3.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-81JVptPkEQkWa11LCIZtWsu5ny4eZNOn50x3RmTNqEI=";
+    hash = "sha256-deOnwZYvjtOMps90fp7OUfzbMxDFsk0Oj72gFoMymAU=";
   };
 
   buildInputs = [ gmp ];
