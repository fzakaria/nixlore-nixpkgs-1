From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.msmart-ng: 2025.2.2 -> 2025.3.1
Date: Fri, 21 Mar 2025 15:00:36 +0000
Message-ID: <391882.patch.a63ee8db3475@nixpkgs.nixlore.dev>
In-Reply-To: <391882@nixpkgs.nixlore.dev>
References: <391882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391882/commits/a63ee8db347528a6180c686cb5624d21e0bb3ae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mill1000/midea-msmart/releases/tag/2025.3.0

https://github.com/mill1000/midea-msmart/releases/tag/2025.3.1

Co-authored-by: emilylange <git@emilylange.de>
---
 pkgs/development/python-modules/msmart-ng/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/msmart-ng/default.nix b/pkgs/development/python-modules/msmart-ng/default.nix
index bbc409ecf6dc..0f01c755834f 100644
--- a/pkgs/development/python-modules/msmart-ng/default.nix
+++ b/pkgs/development/python-modules/msmart-ng/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "msmart-ng";
-  version = "2025.2.2";
+  version = "2025.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mill1000";
     repo = "midea-msmart";
     tag = version;
-    hash = "sha256-h+yWa1N5XmYdWzpEyVtdD/n+A0V1aFRvMHCaty6SnnM=";
+    hash = "sha256-hTYqRJn/ixseHHezfTOG0UzdQmnpn4hACijYOMtwtT8=";
   };
 
   build-system = [
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "msmart" ];
 
   meta = with lib; {
-    changelog = "https://github.com/mill1000/midea-msmart/releases/tag/${version}";
+    changelog = "https://github.com/mill1000/midea-msmart/releases/tag/${src.tag}";
     description = "Python library for local control of Midea (and associated brands) smart air conditioners";
     homepage = "https://github.com/mill1000/midea-msmart";
     license = licenses.mit;
