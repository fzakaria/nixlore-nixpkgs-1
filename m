From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/47] haskell.packages.ghc9121.tagged: 0.8.8 -> 0.8.9
Date: Mon, 30 Dec 2024 12:10:40 +0000
Message-ID: <369373.patch.e3a7759b8f90@nixpkgs.nixlore.dev>
In-Reply-To: <369373@nixpkgs.nixlore.dev>
References: <369373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369373/commits/e3a7759b8f905d168c55f01595f9f675efd57381
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index f59224e9b4a4..69e8482d2f2f 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -59,4 +59,5 @@ self: super: {
 
   # Version upgrades
   splitmix = doDistribute self.splitmix_0_1_1;
+  tagged = doDistribute self.tagged_0_8_9;
 }
