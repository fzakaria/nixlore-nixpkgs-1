From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allmark: fix build
Date: Sat, 02 Nov 2024 18:05:21 +0000
Message-ID: <353186.patch.66a372e60e2b@nixpkgs.nixlore.dev>
In-Reply-To: <353186@nixpkgs.nixlore.dev>
References: <353186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353186/commits/66a372e60e2bc847ef33b59a22af6ab03529caac
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/allmark/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
index 1fcdfce5f6bd..d975cfdcbe0e 100644
--- a/pkgs/by-name/al/allmark/package.nix
+++ b/pkgs/by-name/al/allmark/package.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  buildGoModule,
+  buildGo122Module,
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGo122Module rec {
   pname = "allmark";
   version = "0.10.0";
 
