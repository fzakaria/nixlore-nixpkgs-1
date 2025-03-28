From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/25] zincsearch: unpin Go builder
Date: Fri, 28 Mar 2025 14:36:33 +0000
Message-ID: <394017.patch.81492a48d413@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/81492a48d41354e31eb0b7addadbc0f82e261e92
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/zi/zincsearch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zincsearch/package.nix b/pkgs/by-name/zi/zincsearch/package.nix
index 8a4c4928bdad..47edab16b15f 100644
--- a/pkgs/by-name/zi/zincsearch/package.nix
+++ b/pkgs/by-name/zi/zincsearch/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo122Module,
+  buildGoModule,
   fetchFromGitHub,
   buildNpmPackage,
 }:
@@ -33,7 +33,7 @@ let
   };
 in
 
-buildGo122Module rec {
+buildGoModule rec {
   pname = "zincsearch";
   inherit src version;
 
