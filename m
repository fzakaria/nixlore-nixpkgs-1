From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kaggle: 1.7.4.2 -> 1.7.4.5
Date: Fri, 09 May 2025 01:49:57 +0000
Message-ID: <405443.patch.8e4cedd16595@nixpkgs.nixlore.dev>
In-Reply-To: <405443@nixpkgs.nixlore.dev>
References: <405443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405443/commits/8e4cedd16595209de1f57bacda257d569186418a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kaggle/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kaggle/default.nix b/pkgs/development/python-modules/kaggle/default.nix
index 7d61254006cb..d2276e0cf35e 100644
--- a/pkgs/development/python-modules/kaggle/default.nix
+++ b/pkgs/development/python-modules/kaggle/default.nix
@@ -21,12 +21,12 @@
 
 buildPythonPackage rec {
   pname = "kaggle";
-  version = "1.7.4.2";
+  version = "1.7.4.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-CxRDWPQYe96D6KAzVUm/c2+0ZmlycqE1qYXrbSxvnLY=";
+    hash = "sha256-HZghvWpqFHB0HHbSZJWhhHW1p7/gyAsZGRJUsnNdQd0=";
   };
 
   build-system = [ hatchling ];
