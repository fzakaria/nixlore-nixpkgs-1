From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] haskell.packages.ghc90.sv2v: drop obsolete override
Date: Sun, 01 Jun 2025 21:37:39 +0000
Message-ID: <413046.patch.09bb119fa228@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/09bb119fa228b2347d7adccef4e4751fb10d570a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #407367.
---
 pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
index e074709a19e7..7c6439d1746e 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
@@ -157,9 +157,6 @@ self: super: {
     }
   );
 
-  # Restrictive upper bound on base and containers
-  sv2v = doJailbreak super.sv2v;
-
   # Later versions only support GHC >= 9.2
   ghc-exactprint = self.ghc-exactprint_0_6_4;
 
