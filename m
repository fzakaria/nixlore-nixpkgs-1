From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.botocore-stubs: 1.36.6 -> 1.36.7
Date: Wed, 29 Jan 2025 06:11:33 +0000
Message-ID: <377692.patch.d2b2d6723668@nixpkgs.nixlore.dev>
In-Reply-To: <377692@nixpkgs.nixlore.dev>
References: <377692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377692/commits/d2b2d672366816fc02133b1c83ab43f61f6adb88
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 4bb19c57001f..f2c28cf0a183 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "botocore-stubs";
-  version = "1.36.6";
+  version = "1.36.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit version;
-    hash = "sha256-9HwwA2pePIQu9zR66yBnqVKVmnucMsfcDtJwQKIxNQ0=";
+    hash = "sha256-UcUdpTedPkxMt+Pb6EUfVy7L/mpc7Tp2prlYlB73JAk=";
   };
 
   nativeBuildInputs = [ setuptools ];
