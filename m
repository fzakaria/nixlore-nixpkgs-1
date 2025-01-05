From: "Deniz Alp Durmaz" <denalp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] haskellPackages.espial: Remove maintainer
Date: Sun, 05 Jan 2025 01:30:59 +0000
Message-ID: <371032.patch.2b77c8d4683a@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/2b77c8d4683a59469c0a863e16f5502ea6843d31
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 7b7a78b7f9fc..c6e1a9e3022c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -217,7 +217,6 @@ package-maintainers:
     - nfc
   dalpd:
     - dhall-lsp-server
-    - espial
     - ghc-vis
     - patat
     - svgcairo
