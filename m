From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.mmark-ext: unbreak on ghc9.8
Date: Sat, 23 Mar 2024 11:16:02 +0000
Message-ID: <298331.patch.fa7f4f93ab0f@nixpkgs.nixlore.dev>
In-Reply-To: <298331@nixpkgs.nixlore.dev>
References: <298331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298331/commits/fa7f4f93ab0fabc9e74fc9a19b5bab4c5947877a
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 2206d72fffc5..669890d8ce2b 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -65,6 +65,7 @@ self: super: {
   fourmolu = self.fourmolu_0_15_0_0;
   stylish-haskell = self.stylish-haskell_0_14_6_0;
   hlint = self.hlint_3_8;
+  ghc-syntax-highlighter = self.ghc-syntax-highlighter_0_0_11_0;
 
   # A given major version of ghc-exactprint only supports one version of GHC.
   ghc-exactprint = self.ghc-exactprint_1_8_0_0;
