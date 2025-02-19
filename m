From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/50] traefik: unpin go
Date: Wed, 19 Feb 2025 09:48:39 +0000
Message-ID: <383299.patch.a864db793b4b@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/a864db793b4b8958641141e71cbeda58c06f5363
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/traefik/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/traefik/package.nix b/pkgs/by-name/tr/traefik/package.nix
index 43309734f1ac..b33501a26d9e 100644
--- a/pkgs/by-name/tr/traefik/package.nix
+++ b/pkgs/by-name/tr/traefik/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   fetchzip,
-  buildGo123Module,
+  buildGoModule,
   nixosTests,
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "traefik";
   version = "3.3.3";
 
