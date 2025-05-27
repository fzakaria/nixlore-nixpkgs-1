From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primecountpy: 0.1.0 -> 0.1.1
Date: Tue, 27 May 2025 09:51:39 +0000
Message-ID: <411349.patch.59b5226dd312@nixpkgs.nixlore.dev>
In-Reply-To: <411349@nixpkgs.nixlore.dev>
References: <411349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411349/commits/59b5226dd3120d21cfb381fb53aed683035a4dbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primecountpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/primecountpy/default.nix b/pkgs/development/python-modules/primecountpy/default.nix
index 666713cd95b5..40e5921f3e90 100644
--- a/pkgs/development/python-modules/primecountpy/default.nix
+++ b/pkgs/development/python-modules/primecountpy/default.nix
@@ -12,12 +12,12 @@
 
 buildPythonPackage rec {
   pname = "primecountpy";
-  version = "0.1.0";
+  version = "0.1.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "78fe7cc32115f0669a45d7c90faaf39f7ce3939e39e2e7e5f14c17fe4bff0676";
+    sha256 = "sha256-yFYYF8C+hu7/xBuXtu9hfXlfcs895Z2SNNHIPX5CQDA=";
   };
 
   buildInputs = [ primecount ];
