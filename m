From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.Agda: add ncfavier as maintainer
Date: Thu, 26 Jun 2025 10:46:52 +0000
Message-ID: <420194.patch.62d7a2f5b9d4@nixpkgs.nixlore.dev>
In-Reply-To: <420194@nixpkgs.nixlore.dev>
References: <420194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420194/commits/62d7a2f5b9d4aa4438a8bac330add4178050ea62
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index beeb87c5306f..76c86c899031 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -377,6 +377,7 @@ package-maintainers:
     - warp-systemd
     - amazonka
   ncfavier:
+    - Agda
     - irc-client
     - lambdabot
     - shake
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 755fcf702c1f..6952b9b7a18f 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -1607,6 +1607,7 @@ self: {
       maintainers = [
         lib.maintainers.abbradar
         lib.maintainers.iblech
+        lib.maintainers.ncfavier
         lib.maintainers.turion
       ];
     }
