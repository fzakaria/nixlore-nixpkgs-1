From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] barebox: add lz4 dependency
Date: Sun, 15 Jun 2025 15:20:41 +0000
Message-ID: <416994.patch.4544c27b88b8@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/4544c27b88b801319ae6944e3a116476dbe8537f
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer barebox can compress with lz4, add it as a dependency.
---
 pkgs/misc/barebox/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
index 7e7dc5f43112..bc9c04a62f2c 100644
--- a/pkgs/misc/barebox/default.nix
+++ b/pkgs/misc/barebox/default.nix
@@ -10,6 +10,7 @@
   openssl,
   pkg-config,
   buildPackages,
+  lz4,
 }:
 
 let
@@ -44,6 +45,7 @@ let
         bison
         dtc
         flex
+        lz4
         lzop
         openssl
         pkg-config
