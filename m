From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nextcloud30: 30.0.6 -> 30.0.7
Date: Fri, 14 Mar 2025 22:46:57 +0000
Message-ID: <389965.patch.e44ff33d0240@nixpkgs.nixlore.dev>
In-Reply-To: <389965@nixpkgs.nixlore.dev>
References: <389965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389965/commits/e44ff33d024066d673d17468c40af811ff8e3d38
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud/server/compare/v30.0.6...v30.0.7

Changelog: https://github.com/nextcloud/server/releases/tag/v30.0.7
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index d5ddb7b43f1f..6074caa969c8 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -72,8 +72,8 @@ in
   };
 
   nextcloud30 = generic {
-    version = "30.0.6";
-    hash = "sha256-rA4JG+aSCWXcDILxSbYy1rWt563uhKezyM/YR0UKjdw=";
+    version = "30.0.7";
+    hash = "sha256-3HIxyDKEBoPLcsPYognaFETVXBNVSoTrn656dfDBJQY=";
     packages = nextcloud30Packages;
   };
 
