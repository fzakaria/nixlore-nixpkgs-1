From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.Agda: remove abbradar as maintainer
Date: Thu, 26 Jun 2025 10:46:53 +0000
Message-ID: <420194.patch.c60ce81c6273@nixpkgs.nixlore.dev>
In-Reply-To: <420194@nixpkgs.nixlore.dev>
References: <420194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420194/commits/c60ce81c6273c97f919bbf47a74778fc1aeae771
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They have been inactive for 3 years and are in the "retired nixpkgs
contributors" team.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 --
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 -
 2 files changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 76c86c899031..3cf936d69336 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -126,8 +126,6 @@ extra-packages:
 
 # keep-sorted start skip_lines=1 case=no
 package-maintainers:
-  abbradar:
-    - Agda
   alexfmpe:
     - aeson-gadt-th
     - android-activity
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 6952b9b7a18f..98b9531e2295 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -1605,7 +1605,6 @@ self: {
       description = "A dependently typed functional programming language and proof assistant";
       license = lib.licenses.mit;
       maintainers = [
-        lib.maintainers.abbradar
         lib.maintainers.iblech
         lib.maintainers.ncfavier
         lib.maintainers.turion
