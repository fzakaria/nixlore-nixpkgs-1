From: "Afnan" <github@afnanarise.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-desktop: 3.3.10 -> 3.3.12
Date: Sat, 29 Jun 2024 09:01:06 +0000
Message-ID: <323326.patch.58411c4f6da9@nixpkgs.nixlore.dev>
In-Reply-To: <323326@nixpkgs.nixlore.dev>
References: <323326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323326/commits/58411c4f6da99bd1348afe54d4b6c72ac41715a1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

github-desktop: 3.3.10 -> 3.3.12
---
 pkgs/by-name/gi/github-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index 1ac8deb24861..b624739b2f1a 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -20,22 +20,22 @@
 }:
 
 let
-  rcversion = "2";
+  rcversion = "1";
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "github-desktop";
-  version = "3.3.12";
+  version = "3.3.18";
 
   src =
     let
       urls = {
         "x86_64-linux" = {
           url = "https://github.com/shiftkey/desktop/releases/download/release-${finalAttrs.version}-linux${rcversion}/GitHubDesktop-linux-amd64-${finalAttrs.version}-linux${rcversion}.deb";
-          hash = "sha256-iflKD7NPuZvhxviNW8xmtCOYgdRz1rXiG42ycWCjXiY=";
+          hash = "sha256-0fxn8bkj0hi68986y1ms5r06xffhahyxb656k4xkyglyqa2mfx85=";
         };
         "aarch64-linux" = {
           url = "https://github.com/shiftkey/desktop/releases/download/release-${finalAttrs.version}-linux${rcversion}/GitHubDesktop-linux-arm64-${finalAttrs.version}-linux${rcversion}.deb";
-          hash = "sha256-C9eCvuf/TwXQiYjZ88xSiyaqi8+cppmrLiSYTyQCkmg=";
+          hash = "sha256-1i5kha334ilgp2c0lc4bfrpmcjr7z5wki0b6vqc826s9ar4vcngi=";
         };
       };
     in
