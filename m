From: "Torgeir Strand Henriksen" <torgeirsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hw-kafka-avro: 6.0.1 -> 6.0.2
Date: Fri, 18 Oct 2024 10:23:42 +0000
Message-ID: <349504.patch.657a8d4c345e@nixpkgs.nixlore.dev>
In-Reply-To: <349504@nixpkgs.nixlore.dev>
References: <349504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349504/commits/657a8d4c345e4614c875faf25a1cac766b2cb895
X-GitHub-Login: torgeirsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 84201a103f8c..336fa5ce813d 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -169591,8 +169591,8 @@ self: {
      }:
      mkDerivation {
        pname = "hw-kafka-avro";
-       version = "6.0.1";
-       sha256 = "1910yzn569x9iicd8c8ykkq3p5vz3py6d4j0pvwqy1h07xp528sk";
+       version = "6.0.2";
+       sha256 = "sha256-BugjpdF/hToZrVfppC1HoA9xHjKQBUVOyzoMSN+tmY4=";
        isLibrary = true;
        isExecutable = true;
        libraryHaskellDepends = [
