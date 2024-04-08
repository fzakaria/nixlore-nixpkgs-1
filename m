From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carp: mark broken
Date: Mon, 08 Apr 2024 10:04:17 +0000
Message-ID: <302534.patch.c67b7cf506bb@nixpkgs.nixlore.dev>
In-Reply-To: <302534@nixpkgs.nixlore.dev>
References: <302534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302534/commits/c67b7cf506bbd5245998f9fac6192dff892d6388
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/carp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
index 5abb9b3fe641..69ca47571ecc 100644
--- a/pkgs/development/compilers/carp/default.nix
+++ b/pkgs/development/compilers/carp/default.nix
@@ -56,6 +56,8 @@ haskellPackages.mkDerivation rec {
   homepage    = "https://github.com/carp-lang/Carp";
   license     = lib.licenses.asl20;
   maintainers = with lib.maintainers; [ jluttine ];
+  # Not actively maintained at the moment
+  broken      = true;
 
   # Windows not (yet) supported.
   platforms   = with lib.platforms; unix ++ darwin;
