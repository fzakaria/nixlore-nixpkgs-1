From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] analyzeMFT: init at 4.0.0
Date: Wed, 31 Jul 2024 15:40:23 +0000
Message-ID: <331325.patch.c0644602eb14@nixpkgs.nixlore.dev>
In-Reply-To: <331325@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325/commits/c0644602eb1462d6ce014741d040f8508ed265d0
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Format the analyzeMFT package using nixpkgs-fmt.
---
 pkgs/tools/security/analyzeMFT/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
index 4b2fdbf86e8c..1b45d7ce25df 100644
--- a/pkgs/tools/security/analyzeMFT/default.nix
+++ b/pkgs/tools/security/analyzeMFT/default.nix
@@ -1,7 +1,7 @@
-{ lib
-, python3Packages
-, fetchFromGitHub
-,
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
 }:
 
 python3Packages.buildPythonApplication rec {
