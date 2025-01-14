From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: add alexfmpe as maintainer to more packages
Date: Tue, 14 Jan 2025 00:50:55 +0000
Message-ID: <373593.patch.2a2d18d9f8f6@nixpkgs.nixlore.dev>
In-Reply-To: <373593@nixpkgs.nixlore.dev>
References: <373593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373593/commits/2a2d18d9f8f692e793da1b4bead1a96d30c6f6d2
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 66c94df4dad9..2a782aea883b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -124,7 +124,9 @@ package-maintainers:
     - Agda
   alexfmpe:
     - aeson-gadt-th
+    - android-activity
     - basic-sop
+    - bytestring-aeson-orphans
     - cli-extras
     - cli-git
     - cli-nix
@@ -158,6 +160,7 @@ package-maintainers:
     - large-records
     - lens-sop
     - linux-namespaces
+    - monoid-map
     - monoidal-containers
     - nix-thunk
     - patch
@@ -169,6 +172,8 @@ package-maintainers:
     - reflex-dom
     - reflex-dom-core
     - reflex-gadt-api
+    - reflex-fsnotify
+    - th-abstraction
     - universe
     - universe-some
     - vessel
