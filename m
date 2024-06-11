From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml: remove left-over builder.sh
Date: Tue, 11 Jun 2024 20:06:08 +0000
Message-ID: <319127.patch.7dde830b44c6@nixpkgs.nixlore.dev>
In-Reply-To: <319127@nixpkgs.nixlore.dev>
References: <319127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319127/commits/7dde830b44c61b8df7cebb94a06a0e9e987c8ac8
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This file was last used in 3.08.0.nix removed in #114848 3 years ago.
---
 pkgs/development/compilers/ocaml/builder.sh | 9 ---------
 1 file changed, 9 deletions(-)
 delete mode 100644 pkgs/development/compilers/ocaml/builder.sh

diff --git a/pkgs/development/compilers/ocaml/builder.sh b/pkgs/development/compilers/ocaml/builder.sh
deleted file mode 100644
index 85b26848f4e4..000000000000
--- a/pkgs/development/compilers/ocaml/builder.sh
+++ /dev/null
@@ -1,9 +0,0 @@
-if [ -e "$NIX_ATTRS_SH_FILE" ]; then . "$NIX_ATTRS_SH_FILE"; elif [ -f .attrs.sh ]; then . .attrs.sh; fi
-source $stdenv/setup
-
-configureFlags="-prefix $out $configureFlags"
-genericBuild
-
-#cd emacs/
-#mkdir -p $out/share/ocaml/emacs
-#make EMACSDIR=$out/share/ocaml/emacs install
