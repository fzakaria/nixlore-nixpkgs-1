From: "Pavel Sobolev" <paveloomm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] codon: remove `paveloom` from maintainers
Date: Sat, 13 Jan 2024 16:03:58 +0000
Message-ID: <280761.patch.92b80d64883d@nixpkgs.nixlore.dev>
In-Reply-To: <280761@nixpkgs.nixlore.dev>
References: <280761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280761/commits/92b80d64883da5dd178a0f513eeb62a41dc4a713
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/codon/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
index 70cd16327299..e9393956e473 100644
--- a/pkgs/development/compilers/codon/default.nix
+++ b/pkgs/development/compilers/codon/default.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation {
   meta = {
     description = "A high-performance, zero-overhead, extensible Python compiler using LLVM";
     homepage = "https://docs.exaloop.io/codon";
-    maintainers = [ lib.maintainers.paveloom ];
+    maintainers = [ ];
     license = lib.licenses.bsl11;
     platforms = lib.platforms.all;
   };
