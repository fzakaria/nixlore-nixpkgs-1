From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] haskell.packages.ghc98.attoparsec-aeson: 2.2.0.1 -> 2.2.2.0
Date: Sun, 19 May 2024 16:48:28 +0000
Message-ID: <312934.patch.a6bb510c7065@nixpkgs.nixlore.dev>
In-Reply-To: <312934@nixpkgs.nixlore.dev>
References: <312934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312934/commits/a6bb510c706563f541583f094ad8729c659c19fb
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index d3367a158e82..5248e2d3ab91 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -60,7 +60,7 @@ self: super: {
   # TODO: remove when aeson updates or launches a revision
   # see https://github.com/haskell/aeson/issues/1089 and https://github.com/haskell/aeson/pulls/1088
   aeson = doJailbreak (doDistribute self.aeson_2_2_2_0);
-  attoparsec-aeson = doDistribute self.attoparsec-aeson_2_2_0_1;
+  attoparsec-aeson = doDistribute self.attoparsec-aeson_2_2_2_0;
   xmonad = doDistribute self.xmonad_0_18_0;
   apply-refact = self.apply-refact_0_14_0_0;
   ormolu = self.ormolu_0_7_4_0;
