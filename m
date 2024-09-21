From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: photos-v0.9.35 -> photos-v0.9.42
Date: Sat, 21 Sep 2024 00:42:31 +0000
Message-ID: <343392.patch.cfe89b1f1ba8@nixpkgs.nixlore.dev>
In-Reply-To: <343392@nixpkgs.nixlore.dev>
References: <343392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343392/commits/cfe89b1f1ba835dbf846369b44322b051cc0b0b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index f3e00cf20908..2315b54da363 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule rec {
 
-  version = "photos-v0.9.35";
+  version = "photos-v0.9.42";
   pname = "museum";
 
   src = fetchFromGitHub {
@@ -15,7 +15,7 @@ buildGoModule rec {
     repo = "ente";
     sparseCheckout = [ "server" ];
     rev = version;
-    hash = "sha256-A/M2OhDzzOMGXnaqFFV9Z8bn/3HeZc50p2mIv++Q0uE=";
+    hash = "sha256-Jl1JHDp8hWob1ulh+8xBssLO6gkxNwRnodzisMjwWfQ=";
   };
 
   sourceRoot = "${src.name}/server";
