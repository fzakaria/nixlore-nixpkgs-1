From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] haskell.packages.ghc98.string-random: jailbreak
Date: Sat, 16 Mar 2024 23:26:16 +0000
Message-ID: <296524.patch.7332fdc7e606@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524/commits/7332fdc7e6069bb47a80a42eb91ccfb189a85315
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 2206d72fffc5..a1e816073f50 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -99,6 +99,7 @@ self: super: {
   terminfo_0_4_1_6 = doJailbreak super.terminfo_0_4_1_6;
   HaskellNet-SSL = doJailbreak super.HaskellNet-SSL; # bytestring >=0.9 && <0.12
   raven-haskell = doJailbreak super.raven-haskell; # aeson <2.2
+  string-random = doJailbreak super.string-random; # text >=1.2.2.1 && <2.1
 
   #
   # Test suite issues
