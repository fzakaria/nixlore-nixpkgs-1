From: "Hentioe" <meow.i5.br@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.134.2 -> 0.134.3
Date: Fri, 20 Sep 2024 09:23:18 +0000
Message-ID: <343219.patch.18d974661a98@nixpkgs.nixlore.dev>
In-Reply-To: <343219@nixpkgs.nixlore.dev>
References: <343219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343219/commits/18d974661a989aafa4667d9774a983c2b15acd5b
X-GitHub-Login: Hentioe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 439bc97d7a2d..11e9680d17d9 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, buildGo123Module
+, buildGoModule
 , fetchFromGitHub
 , installShellFiles
 , buildPackages
@@ -8,15 +8,15 @@
 , hugo
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "hugo";
-  version = "0.134.2";
+  version = "0.134.3";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-/jq8YMBgADC2Y98HzZNcDYZ9xhh6am6+G/dgouOGowE=";
+    hash = "sha256-rdXiuFWMB+cTK5mhtpabWq8Uf9ihDnkHNG1JnD3rLKE=";
   };
 
   vendorHash = "sha256-oDa5uWQ/vFSmTNwZ3zsYtsuLCzddV9DeaEGx5krwWRE=";
