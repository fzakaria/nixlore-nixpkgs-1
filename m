From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pebble: 2.10.1 -> 2.10.3
Date: Fri, 11 Dec 2026 17:30:23 +0000
Message-ID: <600920.patch.7b58c5c375c2@nixpkgs.nixlore.dev>
In-Reply-To: <600920@nixpkgs.nixlore.dev>
References: <600920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600920/commits/7b58c5c375c246195aed0d16b0bdb73a6684bfd2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/letsencrypt/pebble/compare/v2.10.1...v2.10.3
---
 pkgs/by-name/pe/pebble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/pebble/package.nix b/pkgs/by-name/pe/pebble/package.nix
index 82ca38e865cc..8abe187968d5 100644
--- a/pkgs/by-name/pe/pebble/package.nix
+++ b/pkgs/by-name/pe/pebble/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "pebble";
-  version = "2.10.1";
+  version = "2.10.3";
 
   src = fetchFromGitHub {
     owner = "letsencrypt";
     repo = "pebble";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-O9lVC/GhbN3R7RuWZzr1kznbz0ffr+qdNSa/FpVTWzY=";
+    hash = "sha256-h2ZHs17GemiDhcsMavCfUds4YHPSF/UObHC31Bw8T4o=";
   };
 
   vendorHash = null;
