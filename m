From: "CrepeGoat" <awqatty.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] format with `nixfmt`
Date: Sun, 18 Aug 2024 05:48:12 +0000
Message-ID: <335520.patch.7e7ccf56fece@nixpkgs.nixlore.dev>
In-Reply-To: <335520@nixpkgs.nixlore.dev>
References: <335520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335520/commits/7e7ccf56feced3f355cc7c4c726a6c25dc03ca0b
X-GitHub-Login: CrepeGoat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixfmt
---
 pkgs/by-name/sp/spade/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 7994c45cbf74..9bda5fc478e7 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, rustPlatform
-, fetchFromGitLab
-, stdenv
-, nix-update
-, writeScript
-, git
-, python312
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  stdenv,
+  nix-update,
+  writeScript,
+  git,
+  python312,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,7 +48,11 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://gitlab.com/spade-lang/spade";
     changelog = "https://gitlab.com/spade-lang/spade/-/blob/${src.rev}/CHANGELOG.md";
     # compiler is eupl12, spade-lang stdlib is both asl20 and mit
-    license = with licenses; [ eupl12 asl20 mit ];
+    license = with licenses; [
+      eupl12
+      asl20
+      mit
+    ];
     maintainers = with maintainers; [ pbsds ];
     mainProgram = "spade";
   };
