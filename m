From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/48] Override `hspec-*` to use latest versions for GHC 9.8
Date: Tue, 12 Dec 2023 04:42:17 +0000
Message-ID: <273710.patch.26afe306e8e3@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/26afe306e8e3d5e889d09115f099e0559badce5b
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 47994fe9f693..507abf3ba2c8 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -54,6 +54,11 @@ self: super: {
   ghc-lib = super.ghc-lib_9_8_1_20231121;
   ghc-lib-parser = super.ghc-lib-parser_9_8_1_20231121;
   github = super.github_0_29;
+  hspec = super.hspec_2_11_7;
+  hspec-core = super.hspec-core_2_11_7;
+  hspec-discover = super.hspec-discover_2_11_7;
+  hspec-hedgehog = super.hspec-hedgehog_0_1_1_0;
+  hspec-meta = super.hspec-meta_2_11_7;
   some = super.some_1_0_6;
   tagged = super.tagged_0_8_8;
 
