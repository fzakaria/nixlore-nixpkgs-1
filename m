From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python311Packages.python-openstackclient: 6.6.0 -> 7.0.0
Date: Mon, 12 Aug 2024 22:01:23 +0000
Message-ID: <334247.patch.ac75d2ec78c7@nixpkgs.nixlore.dev>
In-Reply-To: <334247@nixpkgs.nixlore.dev>
References: <334247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334247/commits/ac75d2ec78c77f5fcba0a18b5479803b9d66ab80
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/python-openstackclient/compare/6.6.0...7.0.0
---
 .../python-modules/python-openstackclient/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-openstackclient/default.nix b/pkgs/development/python-modules/python-openstackclient/default.nix
index e3dd953e93b0..114b2aae444b 100644
--- a/pkgs/development/python-modules/python-openstackclient/default.nix
+++ b/pkgs/development/python-modules/python-openstackclient/default.nix
@@ -13,9 +13,9 @@
   python-ironicclient,
   python-keystoneclient,
   python-manilaclient,
-  python-novaclient,
   python-openstackclient,
   requests-mock,
+  requests,
   setuptools,
   sphinxHook,
   sphinxcontrib-apidoc,
@@ -25,12 +25,12 @@
 
 buildPythonPackage rec {
   pname = "python-openstackclient";
-  version = "6.6.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-u+8e00gpxBBSsuyiZIDinKH3K+BY0UMNpTQexExPKVw=";
+    hash = "sha256-1HDjWYySnZI/12j9+Gb1G9NKkb+xfrcMoTY/q7aL0uA=";
   };
 
   build-system = [
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     pbr
     python-cinderclient
     python-keystoneclient
-    python-novaclient
+    requests
   ];
 
   nativeCheckInputs = [
