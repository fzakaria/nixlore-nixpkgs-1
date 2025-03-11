From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pywbem: update dependencies
Date: Tue, 11 Mar 2025 00:27:44 +0000
Message-ID: <388856.patch.982ef5790c57@nixpkgs.nixlore.dev>
In-Reply-To: <388856@nixpkgs.nixlore.dev>
References: <388856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388856/commits/982ef5790c572b3f206b37ed7a67b59b7e1f77d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywbem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pywbem/default.nix b/pkgs/development/python-modules/pywbem/default.nix
index a6e77de83564..bb0680923968 100644
--- a/pkgs/development/python-modules/pywbem/default.nix
+++ b/pkgs/development/python-modules/pywbem/default.nix
@@ -26,7 +26,7 @@
 buildPythonPackage rec {
   pname = "pywbem";
   version = "1.7.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -42,6 +42,7 @@ buildPythonPackage rec {
     pbr
     ply
     pyyaml
+    requests
     six
     yamlloader
   ];
@@ -54,7 +55,6 @@ buildPythonPackage rec {
     lxml
     pytest
     pytz
-    requests
     requests-mock
     testfixtures
   ];
