From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell-modules/generic-builder: Point doc link to stable
Date: Wed, 12 Jun 2024 22:42:45 +0000
Message-ID: <319407.patch.0c67740589ec@nixpkgs.nixlore.dev>
In-Reply-To: <319407@nixpkgs.nixlore.dev>
References: <319407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319407/commits/0c67740589ec84775398f1d442fa5c6d0574a382
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 22a081c41346..4720132d8d02 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -118,7 +118,7 @@ in
   # to help prevent static Haskell binaries from having erroneous dependencies
   # on GHC.
   #
-  # See https://nixos.org/manual/nixpkgs/unstable/#haskell-packaging-helpers
+  # See https://nixos.org/manual/nixpkgs/stable/#haskell-packaging-helpers
   # or its source doc/languages-frameworks/haskell.section.md
 , disallowGhcReference ? false
 , # Cabal 3.8 which is shipped by default for GHC >= 9.3 always calls
