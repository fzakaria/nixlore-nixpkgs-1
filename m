From: "thielema" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: llvm-ffi switch to LLVM-16
Date: Sun, 22 Oct 2023 08:12:10 +0000
Message-ID: <262690.patch.45e8aec48305@nixpkgs.nixlore.dev>
In-Reply-To: <262690@nixpkgs.nixlore.dev>
References: <262690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262690/commits/45e8aec483057ae3d3cbe255689a2cfaffe40c99
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 61c2e51b7939..863d19f181fe 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2657,7 +2657,7 @@ self: super: {
   tomland = doJailbreak super.tomland;
 
   llvm-ffi = super.llvm-ffi.override {
-    LLVM = pkgs.llvmPackages_13.libllvm;
+    LLVM = pkgs.llvmPackages_16.libllvm;
   };
 
   # libfuse3 fails to mount fuse file systems within the build environment
