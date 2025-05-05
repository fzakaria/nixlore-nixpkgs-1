From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-syntax-highlighting: remove unused input
Date: Mon, 05 May 2025 14:06:34 +0000
Message-ID: <404380.patch.f364b2eb26c0@nixpkgs.nixlore.dev>
In-Reply-To: <404380@nixpkgs.nixlore.dev>
References: <404380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404380/commits/f364b2eb26c01243282da7f12d8920647b313c0e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No diff in output with this removed.
---
 pkgs/by-name/zs/zsh-syntax-highlighting/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix b/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix
index dba2adb6c37d..901df868d17c 100644
--- a/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix
+++ b/pkgs/by-name/zs/zsh-syntax-highlighting/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zsh,
 }:
 
 # To make use of this derivation, use the `programs.zsh.enableSyntaxHighlighting` option
@@ -19,7 +18,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
-  buildInputs = [ zsh ];
 
   installFlags = [ "PREFIX=$(out)" ];
 
