From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tinycc: remove AndersonTorres as maintainer
Date: Sat, 18 Jan 2025 00:33:57 +0000
Message-ID: <374684.patch.653cbc072e81@nixpkgs.nixlore.dev>
In-Reply-To: <374684@nixpkgs.nixlore.dev>
References: <374684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374684/commits/653cbc072e810243e3b056a05ca4c82ce364afbb
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested here[0].

[0]: https://github.com/NixOS/nixpkgs/pull/374684#issuecomment-2599864762
---
 pkgs/development/compilers/tinycc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/tinycc/default.nix b/pkgs/development/compilers/tinycc/default.nix
index 46944eeda2e2..c02368914a77 100644
--- a/pkgs/development/compilers/tinycc/default.nix
+++ b/pkgs/development/compilers/tinycc/default.nix
@@ -132,7 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "tcc";
     maintainers = with lib.maintainers; [
       joachifm
-      AndersonTorres
       onemoresuza
     ];
     platforms = lib.platforms.unix;
