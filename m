From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pglast: 7.5 -> 7.6
Date: Thu, 03 Apr 2025 19:21:41 +0000
Message-ID: <395830.patch.6d6500d66b98@nixpkgs.nixlore.dev>
In-Reply-To: <395830@nixpkgs.nixlore.dev>
References: <395830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395830/commits/6d6500d66b98701b97827c79a462c32cfc00d991
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pglast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pglast/default.nix b/pkgs/development/python-modules/pglast/default.nix
index dc67ee2021a1..a087c17e4afc 100644
--- a/pkgs/development/python-modules/pglast/default.nix
+++ b/pkgs/development/python-modules/pglast/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pglast";
-  version = "7.5";
+  version = "7.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-pYXMhxW4kpM4yhzQzbdAmKxL5txbpbv8xyXkL6v9KmQ=";
+    hash = "sha256-o4rsYxe8ynI93f7WBF3inPHf9K8wgR1YYMVdgsrJFDs=";
   };
 
   build-system = [ setuptools ];
