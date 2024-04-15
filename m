From: "Philipp Joram" <nixpkgs@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haskellPackages.cornelis: Add malo and phijor as maintainers
Date: Mon, 15 Apr 2024 18:00:39 +0000
Message-ID: <304335.patch.14ec6c7b8628@nixpkgs.nixlore.dev>
In-Reply-To: <304335@nixpkgs.nixlore.dev>
References: <304335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304335/commits/14ec6c7b8628c4c5e4d2fdb70c43f93a0e56bb42
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml       | 4 ++++
 pkgs/development/haskell-modules/hackage-packages.nix         | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 2294abaea138..36a457de5fc0 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -254,6 +254,8 @@ package-maintainers:
     - Unique
   libjared:
     - sensei
+  malo:
+    - cornelis
   maralorn:
     - bluefin
     - cabal-fmt
@@ -322,6 +324,8 @@ package-maintainers:
     - titlecase
     - xmonad
     - xmonad-contrib
+  phijor:
+    - cornelis
   poscat:
     - hinit
   psibi:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b8e04d8d8650..dddf66298aad 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -75512,6 +75512,7 @@ self: {
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "cornelis";
+       maintainers = [ lib.maintainers.malo lib.maintainers.phijor ];
        broken = true;
      }) {};
 
