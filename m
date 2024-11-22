From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gmqtt: 0.6.16 -> 0.7.0
Date: Fri, 22 Nov 2024 15:37:37 +0000
Message-ID: <358170.patch.2ab676bc4cea@nixpkgs.nixlore.dev>
In-Reply-To: <358170@nixpkgs.nixlore.dev>
References: <358170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358170/commits/2ab676bc4ceae74b15e8d5f5d129efe60067638b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gmqtt/default.nix b/pkgs/development/python-modules/gmqtt/default.nix
index e56b9f4cfed1..9ae3471bc639 100644
--- a/pkgs/development/python-modules/gmqtt/default.nix
+++ b/pkgs/development/python-modules/gmqtt/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "gmqtt";
-  version = "0.6.16";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-3dH9wcauYE50N3z3DpnwZ+V5wDwccaas1JThmek7f6Q=";
+    hash = "sha256-vt/se6wmtrTOHwxMMs/z1mNSalTIgtMj1BVg/DubRKI=";
   };
 
   build-system = [ setuptools ];
