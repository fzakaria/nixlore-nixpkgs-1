From: "Peter Becich" <peterbecich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.safe-coloured-text-layout: remove pin
Date: Sat, 30 Mar 2024 07:20:38 +0000
Message-ID: <300184.patch.9d2be584a153@nixpkgs.nixlore.dev>
In-Reply-To: <300184@nixpkgs.nixlore.dev>
References: <300184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300184/commits/9d2be584a153a489e8a4d0fdba4baec9bf36e804
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next version 0.1.0.0 will be available when Cabal pin is updated.

https://hackage.haskell.org/package/safe-coloured-text-layout
https://github.com/NorfairKing/safe-coloured-text/issues/9

This does not fix the current breakage of 0.0.0.0.
---
 .../haskell-modules/configuration-hackage2nix/stackage.yaml      | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
index 19a1f753c222..fa978f72ee90 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/stackage.yaml
@@ -2492,7 +2492,6 @@ default-package-overrides:
   - safe ==0.3.21
   - safe-coloured-text ==0.2.0.1
   - safe-coloured-text-gen ==0.0.0.2
-  - safe-coloured-text-layout ==0.0.0.0
   - safe-coloured-text-layout-gen ==0.0.0.0
   - safe-coloured-text-terminfo ==0.1.0.0
   - safecopy ==0.10.4.2
