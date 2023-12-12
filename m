From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] Disable `hls-gadt-plugin`
Date: Tue, 12 Dec 2023 04:42:49 +0000
Message-ID: <273710.patch.1a9e812fb6a6@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/1a9e812fb6a63b9c17762d6146cfb711fda43dfc
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 43a87c98dd17..c0c96acca9bb 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -115,6 +115,7 @@ self: super: {
   haskell-language-server = super.haskell-language-server.override {
     hls-refactor-plugin = null;
     hls-class-plugin = null;
+    hls-gadt-plugin = null;
     hls-hlint-plugin = null;
     hls-rename-plugin = null;
     hls-floskell-plugin = null;
