From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.pbdSLAP: trying to fix build
Date: Fri, 29 Mar 2024 16:08:27 +0000
Message-ID: <300026.patch.d4c083647725@nixpkgs.nixlore.dev>
In-Reply-To: <300026@nixpkgs.nixlore.dev>
References: <300026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300026/commits/d4c0836477256be5b291cb894009f7703d4daf64
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index d96e323a7cdb..16582a63b632 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -933,6 +933,7 @@ let
   packagesToSkipCheck = [
     "Rmpi"     # tries to run MPI processes
     "pbdMPI"   # tries to run MPI processes
+    "pbdSLAP"   # tries to run MPI processes
     "data_table" # fails to rename shared library before check
   ];
 
