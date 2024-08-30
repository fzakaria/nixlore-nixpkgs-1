From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] keeweb: remove dead code
Date: Fri, 30 Aug 2024 20:42:05 +0000
Message-ID: <338469.patch.70aea8ceb38e@nixpkgs.nixlore.dev>
In-Reply-To: <338469@nixpkgs.nixlore.dev>
References: <338469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338469/commits/70aea8ceb38e49f23e633a3c03e10d03093968fa
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeweb/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index d7d0fee52b86..063d59880d61 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -7,11 +7,9 @@
   dpkg,
   autoPatchelfHook,
   wrapGAppsHook3,
-  makeWrapper,
   alsa-lib,
   at-spi2-atk,
   gdk-pixbuf,
-  glibc,
   nss,
   udev,
   gnome-keyring,
@@ -114,7 +112,6 @@ else
     nativeBuildInputs = [
       autoPatchelfHook
       wrapGAppsHook3
-      makeWrapper
     ];
 
     buildInputs = libraries;
