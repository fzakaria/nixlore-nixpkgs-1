From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.snapcast: 2.3.6 -> 2.3.7
Date: Wed, 30 Apr 2025 20:28:17 +0000
Message-ID: <403149.patch.c3eb844a39ad@nixpkgs.nixlore.dev>
In-Reply-To: <403149@nixpkgs.nixlore.dev>
References: <403149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403149/commits/c3eb844a39ad3877b115b84e78d81e00efa5e05c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snapcast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snapcast/default.nix b/pkgs/development/python-modules/snapcast/default.nix
index f7d6f387a1ef..55a766e7ef2f 100644
--- a/pkgs/development/python-modules/snapcast/default.nix
+++ b/pkgs/development/python-modules/snapcast/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "snapcast";
-  version = "2.3.6";
+  version = "2.3.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "happyleavesaoc";
     repo = "python-snapcast";
     tag = version;
-    hash = "sha256-gn+X0DZnox4mkJwDVgwNXae63iGbiqPIO15UV5pDwuY=";
+    hash = "sha256-k6U13vkeOAip94hcEjssFgvMnhpOXG87E0R2Zu1YyY4=";
   };
 
   nativeBuildInputs = [ setuptools ];
