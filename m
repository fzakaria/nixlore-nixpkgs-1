From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] phpactor: format with nixfmt-rfc-style
Date: Mon, 12 Aug 2024 11:55:00 +0000
Message-ID: <334118.patch.67dc98c20d4e@nixpkgs.nixlore.dev>
In-Reply-To: <334118@nixpkgs.nixlore.dev>
References: <334118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334118/commits/67dc98c20d4e37ccc1fd07b00b1b0cb39eeb0da1
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
index eb9532d3d20e..97a02d0e2cb5 100644
--- a/pkgs/by-name/ph/phpactor/package.nix
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, fetchFromGitHub
-, installShellFiles
-, php
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  php,
 }:
 
 php.buildComposerProject (finalAttrs: {
@@ -21,7 +22,7 @@ php.buildComposerProject (finalAttrs: {
 
   postInstall = ''
     installShellCompletion --cmd phpactor \
-      --bash <(php $out/bin/phpactor completion bash)
+    --bash <(php $out/bin/phpactor completion bash)
   '';
 
   meta = {
