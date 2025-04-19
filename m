From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] traefik: 3.3.4 -> 3.3.6
Date: Sat, 19 Apr 2025 16:26:43 +0000
Message-ID: <400112.patch.c562aeb5f4c8@nixpkgs.nixlore.dev>
In-Reply-To: <400112@nixpkgs.nixlore.dev>
References: <400112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400112/commits/c562aeb5f4c86bf677136c1c8a78dac40799e69a
X-GitHub-Login: djds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/traefik/traefik/releases/tag/v3.3.6
---
 pkgs/by-name/tr/traefik/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 99b9858999da..7c387a754035 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -1,22 +1,22 @@
 {
   lib,
   fetchzip,
-  buildGo123Module,
+  buildGo124Module,
   nixosTests,
 }:
 
-buildGo123Module rec {
+buildGo124Module rec {
   pname = "traefik";
-  version = "3.3.4";
+  version = "3.3.6";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${version}/traefik-v${version}.src.tar.gz";
-    hash = "sha256-KXFpdk1VMYzGldFp/b5Ss6aJvL9yG4kSbM4LOIBUL5A=";
+    hash = "sha256-HA/JSwcss5ytGPqe2dqsKTZxuhWeC/yi8Mva4YVFeDs=";
     stripRoot = false;
   };
 
-  vendorHash = "sha256-wtZFViVNvNuhHvI1YR2ome1rs2DIAd3Iurmpi9Y6F2w=";
+  vendorHash = "sha256-23BkkfJ6XLAygeeKipJk4puV5sGILb8rXEEA4qJWZS4=";
 
   subPackages = [ "cmd/traefik" ];
 
