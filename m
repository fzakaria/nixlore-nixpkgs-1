From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] calibre-web: format with nixfmt
Date: Thu, 27 Mar 2025 01:09:24 +0000
Message-ID: <393574.patch.311b0e32487c@nixpkgs.nixlore.dev>
In-Reply-To: <393574@nixpkgs.nixlore.dev>
References: <393574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393574/commits/311b0e32487c4dddd4210f03ef0756b5b5b2148b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5dcac83dfc22bd3dc694d421db958e8a79662cb)
---
 pkgs/by-name/ca/calibre-web/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 397b9e76cfc4..1ce98602d2a7 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, fetchFromGitHub
-, nixosTests
-, nix-update-script
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+  python3,
 }:
 
 let
