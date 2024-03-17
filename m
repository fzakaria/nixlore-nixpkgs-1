From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/72] FreeBSD bootstrap: remove libcxxabi
Date: Sun, 17 Mar 2024 07:48:21 +0000
Message-ID: <296581.patch.e6350928418b@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/e6350928418bfb44b72566751f7404790e92a132
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
index f29ee07c8660..d3e072529799 100644
--- a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -64,7 +64,6 @@ in
     (lib.getLib llvmPackages_16.clang-unwrapped)
     (lib.getLib llvmPackages_16.libllvm)
     (lib.getLib llvmPackages_16.libcxx)
-    (lib.getLib llvmPackages_16.libcxxabi)
     (lib.getLib llvmPackages_16.libunwind)
     (lib.getLib llvmPackages_16.compiler-rt)
     (lib.getLib curl)
@@ -91,7 +90,6 @@ in
     (lib.getDev bzip2)
     (lib.getDev openssl)
     (lib.getDev llvmPackages_16.libcxx)
-    (lib.getDev llvmPackages_16.libcxxabi)
     (lib.getDev llvmPackages_16.compiler-rt)
 
     # misc
