From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 25.09.32961.7 -> 25.09.32961.8
Date: Fri, 11 Apr 2025 23:28:34 +0000
Message-ID: <398035.patch.dcfa22d6bb6d@nixpkgs.nixlore.dev>
In-Reply-To: <398035@nixpkgs.nixlore.dev>
References: <398035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398035/commits/dcfa22d6bb6d3ca90563bb2bcc5a8899565126d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index c5aab60d33bc..008a13240cd7 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "intel-compute-runtime";
-  version = "25.09.32961.7";
+  version = "25.09.32961.8";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = version;
-    hash = "sha256-Rdy6ACGclhBn8bulHdjHuLzaGO2jj04iDGoXeHgl6Hs=";
+    hash = "sha256-KLk9b3HC7FdG730i/DJBXM0gE93K7oS86JslNtODK3Y=";
   };
 
   nativeBuildInputs = [
