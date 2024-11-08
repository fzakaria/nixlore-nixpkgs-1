From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] livepeer: nixfmt
Date: Fri, 08 Nov 2024 04:29:30 +0000
Message-ID: <354396.patch.dd2b6402ca25@nixpkgs.nixlore.dev>
In-Reply-To: <354396@nixpkgs.nixlore.dev>
References: <354396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354396/commits/dd2b6402ca25b270ec567b534214859ecf4e17b3
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/livepeer/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index 695ceeb2b9a0..6fa1c4b8e6e8 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -1,5 +1,10 @@
-{ lib, fetchFromGitHub, buildGoModule
-, pkg-config, ffmpeg, gnutls
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  ffmpeg,
+  gnutls,
 }:
 
 buildGoModule rec {
@@ -21,7 +26,10 @@ buildGoModule rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ ffmpeg gnutls ];
+  buildInputs = [
+    ffmpeg
+    gnutls
+  ];
 
   meta = with lib; {
     description = "Official Go implementation of the Livepeer protocol";
