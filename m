From: "Fiona Zhao" <fiona.zyue@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] Don't use `stylish-haskell` w/ GHC 9.8 for now
Date: Tue, 12 Dec 2023 04:42:51 +0000
Message-ID: <273710.patch.94e8b8faf3a2@nixpkgs.nixlore.dev>
In-Reply-To: <273710@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710/commits/94e8b8faf3a26c20c16a335fbfdf02c5aad00daa
X-GitHub-Login: moonshxne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
index 4841016404fd..d8b633a2fa09 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
@@ -119,6 +119,7 @@ self: super: {
     hls-gadt-plugin = null;
     hls-hlint-plugin = null;
     hls-rename-plugin = null;
+    hls-stylish-haskell-plugin = null;
     hls-floskell-plugin = null;
     hls-retrie-plugin = null;
     hls-splice-plugin = null;
