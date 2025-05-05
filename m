From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autosuggestions: remove unused input
Date: Mon, 05 May 2025 14:05:04 +0000
Message-ID: <404379.patch.1073c982bf8f@nixpkgs.nixlore.dev>
In-Reply-To: <404379@nixpkgs.nixlore.dev>
References: <404379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404379/commits/1073c982bf8f40159d554c4537a81270be53f5b1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-autosuggestions/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-autosuggestions/package.nix b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
index bb5a9c977c2e..9afe6b870916 100644
--- a/pkgs/by-name/zs/zsh-autosuggestions/package.nix
+++ b/pkgs/by-name/zs/zsh-autosuggestions/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zsh,
 }:
 
 # To make use of this derivation, use the `programs.zsh.autosuggestions.enable` option
@@ -19,7 +18,6 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  buildInputs = [ zsh ];
 
   installPhase = ''
     install -D zsh-autosuggestions.zsh \
