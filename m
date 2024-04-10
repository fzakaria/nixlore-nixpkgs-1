From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] crystalline: use llvm18 to match crystal 1.12
Date: Wed, 10 Apr 2024 18:31:11 +0000
Message-ID: <303173.patch.1b2de2cbcf46@nixpkgs.nixlore.dev>
In-Reply-To: <303173@nixpkgs.nixlore.dev>
References: <303173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303173/commits/1b2de2cbcf46b4953ebc60104e9f34781e98fdf7
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f4f754cbf72..0ed3393185a3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14488,7 +14488,7 @@ with pkgs;
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
 
   crystalline = callPackage ../development/tools/language-servers/crystalline {
-    llvmPackages = llvmPackages_15;
+    llvmPackages = llvmPackages_18;
   };
 
   icr = callPackage ../development/tools/icr { };
