From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nezha-theme-admin: 1.1.3 -> 1.2.0
Date: Wed, 11 Dec 2024 06:14:49 +0000
Message-ID: <364131.patch.a6bb29a4b525@nixpkgs.nixlore.dev>
In-Reply-To: <364131@nixpkgs.nixlore.dev>
References: <364131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364131/commits/a6bb29a4b5258d8e08913f60a5e2af49b204d085
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nezhahq/admin-frontend/compare/None...v1.2.0

Changelog: https://github.com/nezhahq/admin-frontend/releases/tag/v1.2.0
---
 pkgs/by-name/ne/nezha-theme-admin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index f0456787af97..4e81519e817c 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -7,17 +7,17 @@
 
 buildNpmPackage rec {
   pname = "nezha-theme-admin";
-  version = "1.1.3";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${version}";
-    hash = "sha256-5+nH2OT8/urH+1fRuwwj1RSQQM1JlKJwjYxEfclq1h8=";
+    hash = "sha256-BnpcCkI6lIno5W3ZemQQf1UVa6bpwmIJ5KXg6BQ5Ur0=";
   };
 
   # TODO: Switch to the bun build function once available in nixpkgs
-  npmDepsHash = "sha256-kY86RpVjv6IU5BBodNbNAQqehP/Iv8DmzqvN7gw/vvs=";
+  npmDepsHash = "sha256-iXSks0LOTdbrSJdnSvzXW53wZanWjyDnL9ODcaBqpHI=";
 
   npmPackFlags = [ "--ignore-scripts" ];
 
