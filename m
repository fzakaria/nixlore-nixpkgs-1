From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] python313Packages.botocore-stubs: 1.37.20 -> 1.37.21
Date: Sat, 29 Mar 2025 08:56:39 +0000
Message-ID: <394230.patch.20ee6e6c6fb0@nixpkgs.nixlore.dev>
In-Reply-To: <394230@nixpkgs.nixlore.dev>
References: <394230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394230/commits/20ee6e6c6fb0133af03622c8141df01a8fedfd5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index e86b479d4cbf..2286823cb723 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "botocore-stubs";
-  version = "1.37.20";
+  version = "1.37.21";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit version;
-    hash = "sha256-KVuSGMCocfk5JuAMG71pVvArOsmwWKRb27AL9ssEVAI=";
+    hash = "sha256-u+cCxDMS3ta0C2ng+B1rv7gPluSqcqd0mICcdbYUl2o=";
   };
 
   nativeBuildInputs = [ setuptools ];
