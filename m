From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] pandoc-crossref: Remove myself as maintainer
Date: Sun, 01 Jun 2025 21:38:41 +0000
Message-ID: <413046.patch.9f40562c5307@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/9f40562c5307bd28c1bf9adc9d1e794167d20741
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 -
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 11c84166d813..7def5b35a564 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -335,7 +335,6 @@ package-maintainers:
     - optics
     - pandoc
     - pandoc-cli
-    - pandoc-crossref
     - postgresql-simple
     - purebred-email
     - reflex-dom
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a43d94f9ae28..ab5392be317a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -498720,7 +498720,6 @@ self: {
       description = "Pandoc filter for cross-references";
       license = lib.licenses.gpl2Only;
       mainProgram = "pandoc-crossref";
-      maintainers = [ lib.maintainers.maralorn ];
     }
   ) { };
 
