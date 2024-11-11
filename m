From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] b2sdk: 2.5.1 -> 2.6.0
Date: Mon, 11 Nov 2024 05:19:02 +0000
Message-ID: <355132.patch.f93cadd900b9@nixpkgs.nixlore.dev>
In-Reply-To: <355132@nixpkgs.nixlore.dev>
References: <355132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355132/commits/f93cadd900b9e982f0e6e6c2eae6ca4e56baa2ce
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/b2sdk/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/b2sdk/default.nix b/pkgs/development/python-modules/b2sdk/default.nix
index df3a868e2e85..7ba0dc0a9bff 100644
--- a/pkgs/development/python-modules/b2sdk/default.nix
+++ b/pkgs/development/python-modules/b2sdk/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "b2sdk";
-  version = "2.5.1";
+  version = "2.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -35,7 +35,6 @@ buildPythonPackage rec {
 
   build-system = [ pdm-backend ];
 
-
   pythonRemoveDeps = [ "setuptools" ];
 
   dependencies =
@@ -81,6 +80,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Backblaze/b2-sdk-python";
     changelog = "https://github.com/Backblaze/b2-sdk-python/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = [ ];
+    maintainers = with maintainers; [ pmw ];
   };
 }
