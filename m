From: "Greg Pfeil" <greg@technomadic.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: add sellout as maintainer for their Hackage packages
Date: Sat, 15 Feb 2025 20:55:31 +0000
Message-ID: <382412.patch.ccfe9e963151@nixpkgs.nixlore.dev>
In-Reply-To: <382412@nixpkgs.nixlore.dev>
References: <382412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382412/commits/ccfe9e96315168e7a0a680ec3ddd5461b9453220
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am adding myself as a maintainer for [Hackage packages I’ve
created](https://hackage.haskell.org/user/sellout). I’ve missed them failing in
the past. A few had been broken in Nixpkgs, only one still is now.
---
 .../haskell-modules/configuration-hackage2nix/main.yaml   | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 447df2a7ce02..515c7735dce6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -407,6 +407,14 @@ package-maintainers:
     - taffybar
     - arbtt
     - lentil
+  sellout:
+    - dualizer
+    - no-recursion
+    - yaya
+    - yaya-containers
+    - yaya-hedgehog
+    - yaya-quickcheck
+    - yaya-unsafe
   sheepforce:
     - mpi-hs
     - mpi-hs-store
