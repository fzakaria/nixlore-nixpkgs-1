From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.synergy: 0.5.1 -> 1.0.0
Date: Wed, 22 Jan 2025 11:44:53 +0000
Message-ID: <375797.patch.5ea74626111a@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/5ea74626111aac77d7b5cf177967dd3cf45f2a91
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/synergy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/synergy/default.nix b/pkgs/development/python-modules/synergy/default.nix
index 6666d2db45e5..8d958862b675 100644
--- a/pkgs/development/python-modules/synergy/default.nix
+++ b/pkgs/development/python-modules/synergy/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "synergy";
-  version = "0.5.1";
+  version = "1.0.0";
   format = "setuptools";
   disabled = pythonOlder "3.5";
 
@@ -21,8 +21,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "djwooten";
     repo = "synergy";
-    rev = "v${version}";
-    sha256 = "1c60dpvr72g4wjqg6bc601kssl5z55v9bg09xbyh9ahch58bi212";
+    tag = "v${version}";
+    sha256 = "sha256-df5CBEcRx55/rSMc6ygMVrHbbEcnU1ISJheO+WoBSCI=";
   };
 
   propagatedBuildInputs = [
