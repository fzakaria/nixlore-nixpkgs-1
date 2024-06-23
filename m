From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] top-level/release-haskell.nix: test packages on GHC 9.6.6
Date: Sun, 23 Jun 2024 11:49:45 +0000
Message-ID: <321948.patch.3094491faefc@nixpkgs.nixlore.dev>
In-Reply-To: <321948@nixpkgs.nixlore.dev>
References: <321948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321948/commits/3094491faefc6bc0549e6e416e5d19446b6018be
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index d2e9e58e4ba9..62fedeead0f6 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -72,6 +72,7 @@ let
     ghc963
     ghc964
     ghc965
+    ghc966
     ghc981
     ghc982
     ghc9101
