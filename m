From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/47] haskell.compiler.ghc98: 9.8.2 -> 9.8.4
Date: Mon, 30 Dec 2024 12:10:53 +0000
Message-ID: <369373.patch.3a08f5ea2c51@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/3a08f5ea2c51f9ccf9e94c5ce6753d75aa542790
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index f6d4aadc6e1a..bf1cd6aa1885 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -385,7 +385,7 @@ in
         buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
         llvmPackages = pkgs.llvmPackages_15;
       };
-      ghc98 = compiler.ghc982; # HLS doesn't work yet with 9.8.3
+      ghc98 = compiler.ghc984;
       ghc9101 = callPackage ../development/compilers/ghc/9.10.1.nix {
         bootPkgs =
           # For GHC 9.6 no armv7l bindists are available.
@@ -595,7 +595,7 @@ in
         ghc = bh.compiler.ghc984;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
       };
-      ghc98 = packages.ghc982; # HLS doesn't work yet with 9.8.3
+      ghc98 = packages.ghc984;
       ghc9101 = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghc9101;
         ghc = bh.compiler.ghc9101;
