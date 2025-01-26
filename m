From: "Davis Schirmer" <git@djds.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] traefik: 3.3.2 -> 3.3.3
Date: Sun, 26 Jan 2025 14:47:44 +0000
Message-ID: <376994.patch.a51a20036dae@nixpkgs.nixlore.dev>
In-Reply-To: <376994@nixpkgs.nixlore.dev>
References: <376994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376994/commits/a51a20036daefd92da40f187dc311b7007b11d46
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/traefik/traefik/releases/tag/v3.3.3
(cherry picked from commit e5e4bdce665e01c0fcd17ff4e9032d384b94a4a2)
---
 pkgs/by-name/tr/traefik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index b90e417172f9..43309734f1ac 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -7,12 +7,12 @@
 
 buildGo123Module rec {
   pname = "traefik";
-  version = "3.3.2";
+  version = "3.3.3";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${version}/traefik-v${version}.src.tar.gz";
-    hash = "sha256-7qS+rOBYDyYI8t0rVNmM0sJjGSdtIVelaIJuW1jaL+g=";
+    hash = "sha256-R9fiCLqzrd9SS6LoQt3jOoEchRnPuhmJqIob8JhzqEU=";
     stripRoot = false;
   };
 
