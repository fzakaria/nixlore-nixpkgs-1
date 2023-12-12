From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/48] Update `aeson-pretty` to go with latest `aeson`
Date: Tue, 12 Dec 2023 04:42:50 +0000
Message-ID: <273710.patch.722ff1e824e5@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/722ff1e824e5b4c07ffc0a4c0dd25e77882b3cc6
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index c0c96acca9bb..4841016404fd 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -50,6 +50,7 @@ self: super: {
   xhtml = null;
 
   aeson = super.aeson_2_2_1_0;
+  aeson-pretty = super.aeson-pretty_0_8_10;
   alex = super.alex_3_4_0_1;
   bifunctors = super.bifunctors_5_6_1;
   cabal-install-solver = super.cabal-install-solver_3_10_2_1;
