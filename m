From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghcHEAD: 9.11.20240323 -> 9.11.20240410
Date: Wed, 10 Apr 2024 10:25:23 +0000
Message-ID: <303077.patch.e9c5bbb35dcd@nixpkgs.nixlore.dev>
In-Reply-To: <303077@nixpkgs.nixlore.dev>
References: <303077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303077/commits/e9c5bbb35dcd047f6c03aeb148b0f77db9fa55ad
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/head.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
index 30e8f4e1d991..73808dc431a9 100644
--- a/pkgs/development/compilers/ghc/head.nix
+++ b/pkgs/development/compilers/ghc/head.nix
@@ -1,7 +1,7 @@
 import ./common-hadrian.nix {
-  version = "9.11.20240323";
-  rev = "8f7cfc7ee00978fda14f31ce4a56ad4639c07138";
-  sha256 = "sha256-UFiZ8Vu45PZ1+QuyoruiXA6ksiFZImQvvsgC3kQCHak=";
+  version = "9.11.20240410";
+  rev = "1b1a92bd25c3f7249cf922c5dbf4415d2de44a36";
+  sha256 = "sha256-2HdhxhVrKn8c/ZOGYoYThqXpod2OPiGXgH+mAV69Ip0=";
   # The STM benchmark contains chanbench.hs and ChanBench.hs causing a hash
   # mismatch on case insensitive filesystems. See also
   # https://gitlab.haskell.org/ghc/packages/stm/-/issues/2
