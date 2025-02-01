From: "Daniel Rolls" <daniel.rolls.27@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.aws-spend-summary: 0.2.0.0 -> 0.2.0.1 and unbreak
Date: Sat, 01 Feb 2025 16:01:12 +0000
Message-ID: <378565.patch.33844fc79810@nixpkgs.nixlore.dev>
In-Reply-To: <378565@nixpkgs.nixlore.dev>
References: <378565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378565/commits/33844fc79810c58da095f80cea1f41e173906697
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index bc58f54209d7..2de24a83204f 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -44889,8 +44889,8 @@ self: {
      }:
      mkDerivation {
        pname = "aws-spend-summary";
-       version = "0.2.0.0";
-       sha256 = "0hsyk496wn96qwsf9p8ari45gdg31p2aazql15kjjgzjlnb83yl0";
+       version = "0.2.0.1";
+       sha256 = "12wyff4n79w2amsxjkcs9wbpgg3szx88jpxypcbjb2bjswqnmhsz";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
