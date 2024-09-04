From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manilaclient: 4.9.1 -> 5.0.0
Date: Wed, 04 Sep 2024 16:02:48 +0000
Message-ID: <339574.patch.a5f5cc39a19c@nixpkgs.nixlore.dev>
In-Reply-To: <339574@nixpkgs.nixlore.dev>
References: <339574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339574/commits/a5f5cc39a19cb5d3bcbbeddef5121ce3e5f1c677
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-manilaclient/default.nix          | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-manilaclient/default.nix b/pkgs/development/python-modules/python-manilaclient/default.nix
index bb444dd15ab2..41b9912463bd 100644
--- a/pkgs/development/python-modules/python-manilaclient/default.nix
+++ b/pkgs/development/python-modules/python-manilaclient/default.nix
@@ -10,7 +10,6 @@
   oslo-utils,
   prettytable,
   requests,
-  simplejson,
   setuptools,
   sphinxHook,
   sphinxcontrib-programoutput,
@@ -23,12 +22,12 @@
 
 buildPythonPackage rec {
   pname = "python-manilaclient";
-  version = "4.9.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-TebykdG0fkeC+5Vs9eiwuJpXam41gg8gR4F2poYKDhI=";
+    hash = "sha256-Mk/MSEYj/poibXl+h318gN3rTuNC/ebhKYO3/ACA4II=";
   };
 
   build-system = [
@@ -48,7 +47,6 @@ buildPythonPackage rec {
     oslo-utils
     prettytable
     requests
-    simplejson
     babel
     osc-lib
     python-keystoneclient
