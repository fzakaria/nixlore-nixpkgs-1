From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/20] rocmPackages: update source for rocm-docs-core
Date: Fri, 16 Feb 2024 02:05:55 +0000
Message-ID: <289187.patch.44640ba5865c@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187/commits/44640ba5865c6095aa617b8dc00cfdd7a64b557b
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocm-docs-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix b/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
index 4c14155b7bdd..2462ac62110e 100644
--- a/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-docs-core/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   format = "pyproject";
 
   src = fetchFromGitHub {
-    owner = "RadeonOpenCompute";
+    owner = "ROCm";
     repo = "rocm-docs-core";
     rev = "v${version}";
     hash = "sha256-p75g68Dn0RrjX9vYY+AWNu0qOKTLsBCnOZekMO0Usho=";
@@ -58,7 +58,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "ROCm Documentation Python package for ReadTheDocs build standardization";
-    homepage = "https://github.com/RadeonOpenCompute/rocm-docs-core";
+    homepage = "https://github.com/ROCm/rocm-docs-core";
     license = with licenses; [ mit cc-by-40 ];
     maintainers = teams.rocm.members;
     platforms = platforms.linux;
