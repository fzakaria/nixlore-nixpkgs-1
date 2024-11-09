From: "Daniel Rolls" <daniel.rolls.27@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.aws-spend-summary add maintainer
Date: Sat, 09 Nov 2024 16:17:00 +0000
Message-ID: <354805.patch.a28a3dc721e5@nixpkgs.nixlore.dev>
In-Reply-To: <354805@nixpkgs.nixlore.dev>
References: <354805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354805/commits/a28a3dc721e58f50656d1f399c2bb790dc274753
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 53acd512a0ef..0ec6652431cd 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -200,6 +200,7 @@ package-maintainers:
     - patat
     - svgcairo
   danielrolls:
+    - aws-spend-summary
     - byte-count-reader
     - shellify
     - specup
