From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ripasso-cursive: remove unneeded clang dependency
Date: Wed, 04 Dec 2024 12:04:11 +0000
Message-ID: <361736.patch.1a2282008d5a@nixpkgs.nixlore.dev>
In-Reply-To: <361736@nixpkgs.nixlore.dev>
References: <361736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361736/commits/1a2282008d5ae22857f5967e5c64d78a2aa0aea1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripasso-cursive/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index a595a724de2b..73627babc845 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -9,7 +9,6 @@
   gpgme,
   xorg,
   nettle,
-  clang,
   installShellFiles,
 }:
 
@@ -37,7 +36,6 @@ rustPlatform.buildRustPackage rec {
     gpgme
     python3
     installShellFiles
-    clang
     rustPlatform.bindgenHook
   ];
 
