From: "Aniruddh Agarwal" <me@anrddh.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stats: 2.11.26 -> 2.11.30
Date: Wed, 05 Feb 2025 12:52:53 +0000
Message-ID: <379601.patch.f94852ac7ce1@nixpkgs.nixlore.dev>
In-Reply-To: <379601@nixpkgs.nixlore.dev>
References: <379601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379601/commits/f94852ac7ce12449d3c1834ab8bd2d0f27b316fc
X-GitHub-Login: butterthebuddha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/exelban/stats/releases/tag/v2.11.30
Diff: https://github.com/exelban/stats/compare/v2.11.26...v2.11.30
---
 pkgs/by-name/st/stats/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index 4a9c31379d0d..ada8ab1d47b0 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stats";
-  version = "2.11.26";
+  version = "2.11.30";
 
   src = fetchurl {
     url = "https://github.com/exelban/stats/releases/download/v${finalAttrs.version}/Stats.dmg";
-    hash = "sha256-WRbBqgjNn9W9qRFlbuNAOr8L6lzI1DpTsTCgCQiKSnU=";
+    hash = "sha256-WkNiZZq2PfGp65d82YHupiczojSktDAe4p4WiUj5xWM=";
   };
 
   sourceRoot = ".";
