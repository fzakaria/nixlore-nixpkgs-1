From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] photofield: unpin Go builder
Date: Fri, 28 Mar 2025 14:36:34 +0000
Message-ID: <394017.patch.b6729c8121be@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/b6729c8121beeb7a9cc4869f3def5152d843aced
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/ph/photofield/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photofield/package.nix b/pkgs/by-name/ph/photofield/package.nix
index 89e6f736a75f..f97c0d971d38 100644
--- a/pkgs/by-name/ph/photofield/package.nix
+++ b/pkgs/by-name/ph/photofield/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGo122Module,
+  buildGoModule,
   buildNpmPackage,
   makeWrapper,
   exiftool,
@@ -36,7 +36,7 @@ let
   };
 in
 
-buildGo122Module {
+buildGoModule {
   pname = "photofield";
   inherit version src;
 
