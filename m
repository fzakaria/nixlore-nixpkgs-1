From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waybar-mpris: remove unused dependency
Date: Sat, 30 Dec 2023 19:57:30 +0000
Message-ID: <277780.patch.ad6bc6f68072@nixpkgs.nixlore.dev>
In-Reply-To: <277780@nixpkgs.nixlore.dev>
References: <277780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277780/commits/ad6bc6f680720e0a3410845181cf0105ec208b50
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waybar-mpris/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/wa/waybar-mpris/package.nix b/pkgs/by-name/wa/waybar-mpris/package.nix
index d9726f2213ff..e6eeb27ea008 100644
--- a/pkgs/by-name/wa/waybar-mpris/package.nix
+++ b/pkgs/by-name/wa/waybar-mpris/package.nix
@@ -1,7 +1,6 @@
 { lib
 , fetchgit
 , buildGoModule
-, installShellFiles
 }:
 
 buildGoModule {
@@ -16,8 +15,6 @@ buildGoModule {
 
   vendorHash = "sha256-85jFSAOfNMihv710LtfETmkKRqcdRuFCHVuPkW94X/Y=";
 
-  nativeBuildInputs = [ installShellFiles ];
-
   ldflags = [
     "-s"
     "-w"
