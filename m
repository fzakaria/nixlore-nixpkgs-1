From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waveterm: 0.10.0 -> 0.10.1
Date: Fri, 13 Dec 2024 01:26:19 +0000
Message-ID: <364769.patch.356192aa9eb7@nixpkgs.nixlore.dev>
In-Reply-To: <364769@nixpkgs.nixlore.dev>
References: <364769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364769/commits/356192aa9eb785a0723f01b0e9b39d7e6cd61769
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index e8c013063129..8537dc221c09 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -34,7 +34,7 @@
 let
   selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
   pname = "waveterm";
-  version = "0.10.0";
+  version = "0.10.1";
   passthru.updateScript = ./update.sh;
 
   desktopItems = [
@@ -93,8 +93,8 @@ let
           aarch64-linux = "arm64";
         };
         hash = selectSystem {
-          x86_64-linux = "sha256-8q106czSyn+2VauUpPp06yZl3tlQk64s6eB74h/mO9s=";
-          aarch64-linux = "sha256-HxzTCM2csXMqXNyNoyJ+gyyV/n5P61W6lVMgKGGFXBA=";
+          x86_64-linux = "sha256-zv8ndwMt4VqsdJEEdfXzK4rnyslxF/gwnFdUu5OavNY=";
+          aarch64-linux = "sha256-6EFk1CDPeYc1KWeIxBQEsMLA9tYpnSxjG+yRg5CkGZA=";
         };
       in
       fetchzip {
@@ -171,8 +171,8 @@ let
           aarch64-darwin = "arm64";
         };
         hash = selectSystem {
-          x86_64-darwin = "sha256-LdB0WXxUAxB7yDC+tWx6/qZClyMidExBIpitY3qUC1Q=";
-          aarch64-darwin = "sha256-JEMq/N6d6lHpXag8stAi8s5dV61V5cfc9QADVLmYzeQ=";
+          x86_64-darwin = "sha256-7TCDg0TU0Bx9WLwLiQRcyzrFTlmkXYQIpya2SUiEXoc=";
+          aarch64-darwin = "sha256-pVxPmTz1bCKREUOvA3Jrf7kiOI5iLzqgnutblEqc4IA=";
         };
       in
       fetchurl {
