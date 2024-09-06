From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: photos-v0.9.30 -> photos-v0.9.35
Date: Fri, 06 Sep 2024 20:54:36 +0000
Message-ID: <340195.patch.d71269b6e958@nixpkgs.nixlore.dev>
In-Reply-To: <340195@nixpkgs.nixlore.dev>
References: <340195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340195/commits/d71269b6e9587f909a6476ea040ed3b06add203b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index 679277118a99..f3e00cf20908 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule rec {
 
-  version = "photos-v0.9.30";
+  version = "photos-v0.9.35";
   pname = "museum";
 
   src = fetchFromGitHub {
@@ -15,7 +15,7 @@ buildGoModule rec {
     repo = "ente";
     sparseCheckout = [ "server" ];
     rev = version;
-    hash = "sha256-R85eI8n9jQB55l8V4881X74RGH3k0JhGS+phLBrZHvc=";
+    hash = "sha256-A/M2OhDzzOMGXnaqFFV9Z8bn/3HeZc50p2mIv++Q0uE=";
   };
 
   sourceRoot = "${src.name}/server";
