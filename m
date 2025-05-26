From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adw-gtk3: 5.10 -> 6.2
Date: Mon, 26 May 2025 00:35:40 +0000
Message-ID: <407739.c2908207857@nixpkgs.nixlore.dev>
In-Reply-To: <407739@nixpkgs.nixlore.dev>
References: <407739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407739#issuecomment-2908207857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this alternative description? It removes the passive voice.

Also if you wish, you can add me as a maintainer as well.

```patch
diff --git a/pkgs/by-name/ad/adw-gtk3/package.nix b/pkgs/by-name/ad/adw-gtk3/package.nix
index 395f60d5571f..ae37d2f99253 100644
--- a/pkgs/by-name/ad/adw-gtk3/package.nix
+++ b/pkgs/by-name/ad/adw-gtk3/package.nix
@@ -28,13 +28,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Theme from libadwaita ported to GTK-3";
+    description = "Unofficial GTK3 port of Libadwaita";
     homepage = "https://github.com/lassekongo83/adw-gtk3";
     license = lib.licenses.lgpl21Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       ciferkey
       Gliczy
+      normalcea
     ];
   };
 })
```
