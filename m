From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/47] haskell.packages.ghc98: bump upgrades to their latest hackage rel.
Date: Mon, 30 Dec 2024 12:10:29 +0000
Message-ID: <369373.patch.48d7ea883c55@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/48d7ea883c55610819ba736fe9f803a6e375e339
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should keep an eye on megaparsec which had a breaking update
according to PVP.
---
 .../haskell-modules/configuration-ghc-9.8.x.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index b748fae413da..b221bcf2e589 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -53,11 +53,11 @@ self: super: {
   #
   # Version upgrades
   #
-  th-abstraction = doDistribute self.th-abstraction_0_7_0_0;
-  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_8_3_20241103;
+  th-abstraction = doDistribute self.th-abstraction_0_7_1_0;
+  ghc-lib-parser = doDistribute self.ghc-lib-parser_9_8_4_20241130;
   ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_8_0_2;
-  ghc-lib = doDistribute self.ghc-lib_9_8_3_20241103;
-  megaparsec = doDistribute self.megaparsec_9_6_1;
+  ghc-lib = doDistribute self.ghc-lib_9_8_4_20241130;
+  megaparsec = doDistribute self.megaparsec_9_7_0;
   # aeson 2.2.3.0 seemingly unnecessesarily bumped the lower bound on hashable
   # https://github.com/haskell/aeson/commit/1a666febd0775d8e88d315ece1b97cd20602fb5f
   aeson = doJailbreak (doDistribute self.aeson_2_2_3_0);
