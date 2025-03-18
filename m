From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-deviceid: 0.1.0 -> 0.1.1
Date: Tue, 18 Mar 2025 05:33:54 +0000
Message-ID: <390860.patch.6c38886c4052@nixpkgs.nixlore.dev>
In-Reply-To: <390860@nixpkgs.nixlore.dev>
References: <390860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390860/commits/6c38886c405268fc268c1947c36abb2486ae3538
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-deviceid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-deviceid/default.nix b/pkgs/development/python-modules/py-deviceid/default.nix
index ce71dd84ec0b..8901ba9e87b8 100644
--- a/pkgs/development/python-modules/py-deviceid/default.nix
+++ b/pkgs/development/python-modules/py-deviceid/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "py-deviceid";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "py_deviceid";
     inherit version;
-    hash = "sha256-RZBA/eCyhWPjx1//2Y8zPhmZ5BzEoNCYc+AFC9UNkEk=";
+    hash = "sha256-w+dXetojZm5/OeaTcN/ap2/p3nnAJjU3bWqgIpv6MOM=";
   };
 
   build-system = [
