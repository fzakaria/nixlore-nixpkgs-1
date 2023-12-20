From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] release-haskell.nix: add missing ghc948 jobs
Date: Wed, 20 Dec 2023 09:53:13 +0000
Message-ID: <275606.patch.bd16733467de@nixpkgs.nixlore.dev>
In-Reply-To: <275606@nixpkgs.nixlore.dev>
References: <275606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275606/commits/bd16733467dee0b515fc0c0f8a56b9d548fc132c
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index f1b5645e52b6..eb72f5b97c10 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -70,6 +70,7 @@ let
     ghc945
     ghc946
     ghc947
+    ghc948
     ghc962
     ghc963
     ghc981
@@ -567,6 +568,7 @@ let
         compilerNames.ghc945
         compilerNames.ghc946
         compilerNames.ghc947
+        compilerNames.ghc948
         compilerNames.ghc962
         compilerNames.ghc963
       ];
