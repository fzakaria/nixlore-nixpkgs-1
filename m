From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.azure-mgmt-hdinsight: remove msrestazure dependency
Date: Thu, 05 Dec 2024 18:14:17 +0000
Message-ID: <362154.patch.d6a797d5c95d@nixpkgs.nixlore.dev>
In-Reply-To: <362154@nixpkgs.nixlore.dev>
References: <362154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362154/commits/d6a797d5c95d2a2a96eedc69cb5c174f5c3ee30f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/azure-mgmt-hdinsight/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-hdinsight/default.nix b/pkgs/development/python-modules/azure-mgmt-hdinsight/default.nix
index 2007e304f3ab..1799336ccd64 100644
--- a/pkgs/development/python-modules/azure-mgmt-hdinsight/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-hdinsight/default.nix
@@ -5,7 +5,6 @@
   buildPythonPackage,
   fetchPypi,
   msrest,
-  msrestazure,
   pythonOlder,
   setuptools,
 }:
@@ -29,7 +28,6 @@ buildPythonPackage rec {
     azure-common
     azure-mgmt-core
     msrest
-    msrestazure
   ];
 
   # no tests included
