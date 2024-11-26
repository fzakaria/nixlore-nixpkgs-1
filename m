From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/meilisearch: format
Date: Tue, 26 Nov 2024 07:15:41 +0000
Message-ID: <359206.patch.ab7abb5c80ca@nixpkgs.nixlore.dev>
In-Reply-To: <359206@nixpkgs.nixlore.dev>
References: <359206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359206/commits/ab7abb5c80ca9692deb2af4cf17b0fbff17dfe63
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/meilisearch.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
index 07c6a507074f..8f0f363efa1e 100644
--- a/nixos/modules/services/search/meilisearch.nix
+++ b/nixos/modules/services/search/meilisearch.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 with lib;
 
@@ -8,7 +13,10 @@ let
 in
 {
 
-  meta.maintainers = with maintainers; [ Br1ght0ne happysalada ];
+  meta.maintainers = with maintainers; [
+    Br1ght0ne
+    happysalada
+  ];
   meta.doc = ./meilisearch.md;
 
   ###### interface
@@ -37,7 +45,10 @@ in
     environment = mkOption {
       description = "Defines the running environment of MeiliSearch.";
       default = "development";
-      type = types.enum [ "development" "production" ];
+      type = types.enum [
+        "development"
+        "production"
+      ];
     };
 
     # TODO change this to LoadCredentials once possible
