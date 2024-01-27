From: "Daniel Rolls" <daniel.rolls.27@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.specup add maintainer
Date: Sat, 27 Jan 2024 14:47:43 +0000
Message-ID: <284268.patch.43231111d213@nixpkgs.nixlore.dev>
In-Reply-To: <284268@nixpkgs.nixlore.dev>
References: <284268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284268/commits/43231111d21305349a717a53c8f9dfae094e26ed
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index ece948aea556..535cd42f04e0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -152,6 +152,7 @@ package-maintainers:
   danielrolls:
     - byte-count-reader
     - shellify
+    - specup
   domenkozar:
     - cachix
     - cachix-api
