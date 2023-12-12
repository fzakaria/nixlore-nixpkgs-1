From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/48] Upgrade `attoparsec-aeson` to go with latest `aeson`
Date: Tue, 12 Dec 2023 04:42:53 +0000
Message-ID: <273710.patch.811fc03b3b27@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/811fc03b3b2720c9d3192004a221ee05b24e8a10
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index d8b633a2fa09..7736a0af6d41 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -51,6 +51,7 @@ self: super: {
 
   aeson = super.aeson_2_2_1_0;
   aeson-pretty = super.aeson-pretty_0_8_10;
+  attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
   alex = super.alex_3_4_0_1;
   bifunctors = super.bifunctors_5_6_1;
   cabal-install-solver = super.cabal-install-solver_3_10_2_1;
