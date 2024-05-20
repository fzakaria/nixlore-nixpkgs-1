From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.netapp-ontap: 9.14.1.0 -> 9.15.1.0
Date: Mon, 20 May 2024 02:21:40 +0000
Message-ID: <313035.patch.e9c6dbb887db@nixpkgs.nixlore.dev>
In-Reply-To: <313035@nixpkgs.nixlore.dev>
References: <313035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313035/commits/e9c6dbb887db72e491164cf3e1c8e14f848c3215
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/netapp-ontap/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/netapp-ontap/default.nix b/pkgs/development/python-modules/netapp-ontap/default.nix
index 9b114fd1bb04..f41a841b40a1 100644
--- a/pkgs/development/python-modules/netapp-ontap/default.nix
+++ b/pkgs/development/python-modules/netapp-ontap/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "netapp-ontap";
-  version = "9.14.1.0";
+  version = "9.15.1.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "netapp_ontap";
     inherit version;
-    sha256 = "sha256-nh7SHcyujTVXSgxQajRA4EueN6Hf8cKueQbsbnr6+qw=";
+    sha256 = "sha256-cw8wfMKBbzN4HWLg8Xxzpnv05atKWeTZlBaBIaNWTvo=";
   };
 
   propagatedBuildInputs = [
