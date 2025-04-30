From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghcHEAD: 9.13.20250205 -> 9.13.20250428
Date: Wed, 30 Apr 2025 09:23:52 +0000
Message-ID: <403002.patch.774d5c302f53@nixpkgs.nixlore.dev>
In-Reply-To: <403002@nixpkgs.nixlore.dev>
References: <403002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403002/commits/774d5c302f532023d97e20cf4afafc242fbc1516
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 483ff60a256d..eff1902bc83f 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,5 +1,5 @@
 import ./common-hadrian.nix {
-  version = "9.13.20250205";
-  rev = "5622a14a7a036ab36e28963a4fba826a5ac798a7";
-  sha256 = "1djhs67gz136xvky7wsv44ic60j7xk4fzabr5why2jh312r4vlr4";
+  version = "9.13.20250428";
+  rev = "22d11fa818fae2c95c494fc0fac1f8cb4c6e7cb6";
+  sha256 = "0f3xc4k662yrlx8abqqrbgvwzr0ffnpiw8z4a47nnai4xk5k0wjl";
 }
