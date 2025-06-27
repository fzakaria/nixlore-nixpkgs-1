From: "HttpRafa" <60099368+HttpRafa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labymod-launcher: 2.1.10 -> 2.1.12
Date: Fri, 27 Jun 2025 14:51:34 +0000
Message-ID: <420552.patch.75faf48d819d@nixpkgs.nixlore.dev>
In-Reply-To: <420552@nixpkgs.nixlore.dev>
References: <420552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420552/commits/75faf48d819d0ac3202ff4bce8dc29bb4963ea49
X-GitHub-Login: HttpRafa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/labymod-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labymod-launcher/package.nix b/pkgs/by-name/la/labymod-launcher/package.nix
index 1e1df3956bb0..6c6134dbd57a 100644
--- a/pkgs/by-name/la/labymod-launcher/package.nix
+++ b/pkgs/by-name/la/labymod-launcher/package.nix
@@ -6,12 +6,12 @@
 
 let
   pname = "labymod-launcher";
-  version = "2.1.10";
+  version = "2.1.12";
 
   src = fetchurl {
     name = "labymod-launcher";
     url = "https://releases.r2.labymod.net/launcher/linux/x64/LabyMod%20Launcher-${version}.AppImage";
-    hash = "sha256-yRzk1bish/KBe15rnnbaft3358zSv7WaejdvXAdpEC4=";
+    hash = "sha256-n0ipNxtmVSG/Do5UcFpWhGH+4SO3ZljsUXPW4hYzkZU=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
