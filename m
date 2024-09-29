From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.sphinx-autobuild: 2024.04.16 -> 2024.09.19
Date: Sun, 29 Sep 2024 16:51:39 +0000
Message-ID: <345326.patch.db672d6e269b@nixpkgs.nixlore.dev>
In-Reply-To: <345326@nixpkgs.nixlore.dev>
References: <345326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345326/commits/db672d6e269ba57693afa0926711d52789b3cf3f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinx-autobuild/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-autobuild/default.nix b/pkgs/development/python-modules/sphinx-autobuild/default.nix
index b802384ae133..33314d868f6d 100644
--- a/pkgs/development/python-modules/sphinx-autobuild/default.nix
+++ b/pkgs/development/python-modules/sphinx-autobuild/default.nix
@@ -8,6 +8,7 @@
 
   # dependencies
   colorama,
+  httpx,
   sphinx,
   starlette,
   uvicorn,
@@ -20,20 +21,21 @@
 
 buildPythonPackage rec {
   pname = "sphinx-autobuild";
-  version = "2024.04.16";
+  version = "2024.09.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sphinx-doc";
     repo = "sphinx-autobuild";
     rev = "refs/tags/${version}";
-    hash = "sha256-5HgRqt2ZTGcQ6X2sZN0gRfahmwlqpDbae5gOnGa02L0=";
+    hash = "sha256-azSQ524iXWeW7D1NgpWErFL4K0TBZ8ib6lRr1J246h4=";
   };
 
   build-system = [ flit-core ];
 
   dependencies = [
     colorama
+    httpx
     sphinx
     starlette
     uvicorn
