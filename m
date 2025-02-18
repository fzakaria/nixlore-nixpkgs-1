From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.simsimd: 6.3.0 -> 6.3.3
Date: Tue, 18 Feb 2025 08:33:09 +0000
Message-ID: <383053.patch.b39eabfc8a7a@nixpkgs.nixlore.dev>
In-Reply-To: <383053@nixpkgs.nixlore.dev>
References: <383053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383053/commits/b39eabfc8a7ad27ac5b16ba717eba4089ba20194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simsimd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/simsimd/default.nix b/pkgs/development/python-modules/simsimd/default.nix
index 2dbd8773d86d..1bc5590ca90c 100644
--- a/pkgs/development/python-modules/simsimd/default.nix
+++ b/pkgs/development/python-modules/simsimd/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "simsimd";
-  version = "6.3.0";
+  version = "6.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashvardanian";
     repo = "simsimd";
     tag = "v${version}";
-    hash = "sha256-RQgPjU2uOxOnDacIARMAkKvnUIHLzRsaxLERmTrLj1Q=";
+    hash = "sha256-8D3mMhGrHATqxc79OvfcG92UnDGjU6YDfFjReXdR6cs=";
   };
 
   build-system = [
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/ashvardanian/SimSIMD/releases/tag/v${version}";
+    changelog = "https://github.com/ashvardanian/SimSIMD/releases/tag/${src.tag}";
     description = "Portable mixed-precision BLAS-like vector math library for x86 and ARM";
     homepage = "https://github.com/ashvardanian/simsimd";
     license = lib.licenses.asl20;
