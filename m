From: "Cameron Smith" <cameron.ray.smith@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rna-star: replace `star` with `rna-star`
Date: Fri, 04 Jul 2025 03:09:20 +0000
Message-ID: <422265.patch.528820353c8e@nixpkgs.nixlore.dev>
In-Reply-To: <422265@nixpkgs.nixlore.dev>
References: <422265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422265/commits/528820353c8e06aa40353b4da46bcdc00010ea78
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Cameron Smith <cameron.ray.smith@gmail.com>
---
 pkgs/by-name/rn/rna-star/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rn/rna-star/package.nix b/pkgs/by-name/rn/rna-star/package.nix
index de1df1bc4ef6..846db2f0f30a 100644
--- a/pkgs/by-name/rn/rna-star/package.nix
+++ b/pkgs/by-name/rn/rna-star/package.nix
@@ -5,13 +5,13 @@
   xxd,
   zlib,
   llvmPackages,
-  star,
+  rna-star,
   testers,
   nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
-  pname = "star";
+  pname = "rna-star";
   version = "2.7.11b";
 
   src = fetchFromGitHub {
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests.version = testers.testVersion {
-    package = star;
+    package = rna-star;
     command = "STAR --version";
   };
 
