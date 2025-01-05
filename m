From: "Joachim Breitner" <mail@joachim-breitner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] stop maintaining candid and leb128-cereal
Date: Sun, 05 Jan 2025 01:30:58 +0000
Message-ID: <371032.patch.c88013f75776@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/c88013f757761449fa21d7eed1398c99d5f82813
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These haven't found any users really, so not really worth maintaining.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 7b7a78b7f9fc..03eae1ce22c5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -369,8 +369,6 @@ package-maintainers:
     - shake
   nomeata:
     - cabal-plan-bounds
-    - candid
-    - leb128-cereal
     - lhs2tex
     - rec-def
     - tasty-expected-failure
