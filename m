From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.types-setuptools: 69.1.0.20240217 -> 69.1.0.20240223
Date: Fri, 23 Feb 2024 10:23:26 +0000
Message-ID: <290839.patch.dd24bffaeaa4@nixpkgs.nixlore.dev>
In-Reply-To: <290839@nixpkgs.nixlore.dev>
References: <290839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290839/commits/dd24bffaeaa4222b9b4db285d08ada122ec29e2d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-setuptools/default.nix b/pkgs/development/python-modules/types-setuptools/default.nix
index f680ef0483b3..5f527ad543a4 100644
--- a/pkgs/development/python-modules/types-setuptools/default.nix
+++ b/pkgs/development/python-modules/types-setuptools/default.nix
@@ -6,12 +6,12 @@
 
 buildPythonPackage rec {
   pname = "types-setuptools";
-  version = "69.1.0.20240217";
+  version = "69.1.0.20240223";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-JD/syIULb3+/qEurGOyTQHBGpOkRMAVv1afK75car/k=";
+    hash = "sha256-iohqH9BrZoeC372t7U/YpOjJ89jUwCrN0SQN8Jj1C/c=";
   };
 
   nativeBuildInputs = [
