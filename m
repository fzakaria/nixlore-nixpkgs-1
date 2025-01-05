From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] haskell.packages.ghc9121: remove all references to removed attrs
Date: Sun, 05 Jan 2025 17:20:20 +0000
Message-ID: <371195.patch.e5d3bf42ff53@nixpkgs.nixlore.dev>
In-Reply-To: <371195@nixpkgs.nixlore.dev>
References: <371195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371195/commits/e5d3bf42ff5321656294e5a2977b6a9775e6d11a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index 8fea913cb2c9..d448a9c3f74f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -59,10 +59,7 @@ self: super: {
 
   # Version upgrades
   htree = doDistribute self.htree_0_2_0_0;
-  primitive = doDistribute self.primitive_0_9_0_0;
-  splitmix = doDistribute self.splitmix_0_1_1;
   tagged = doDistribute self.tagged_0_8_9;
-  tar = doDistribute self.tar_0_6_3_0;
 
   # Test suite issues
   call-stack = dontCheck super.call-stack; # https://github.com/sol/call-stack/issues/19
