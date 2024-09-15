From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg: drop freeimage from passthru tests
Date: Sun, 15 Sep 2024 01:14:01 +0000
Message-ID: <341943.patch.1fb8dbc65a97@nixpkgs.nixlore.dev>
In-Reply-To: <341943@nixpkgs.nixlore.dev>
References: <341943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341943/commits/1fb8dbc65a97ce88f6a23c09a8101fea41d0f2c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libjpeg-turbo/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libjpeg-turbo/default.nix b/pkgs/development/libraries/libjpeg-turbo/default.nix
index 7343dbcaaf4b..eb638d8c6e74 100644
--- a/pkgs/development/libraries/libjpeg-turbo/default.nix
+++ b/pkgs/development/libraries/libjpeg-turbo/default.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     inherit
       dvgrab
       epeg
-      freeimage
       gd
       graphicsmagick
       imagemagick
