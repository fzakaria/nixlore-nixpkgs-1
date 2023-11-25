From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.ddterm: unbreak
Date: Sat, 25 Nov 2023 12:22:16 +0000
Message-ID: <269869.patch.a14f2a4db0ec@nixpkgs.nixlore.dev>
In-Reply-To: <269869@nixpkgs.nixlore.dev>
References: <269869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269869/commits/a14f2a4db0eccfbee82ecbb3172c1c09b3abc4c2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57fad0dbec2cb99494e8cd260da32f51dfd4716f)
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index e195ebc9b8e3..d200a80a30fb 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -51,7 +51,6 @@ super: lib.trivial.pipe super [
     buildInputs = [ vte ];
     postFixup = ''
       wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/bin/com.github.amezin.ddterm"
-      wrapGApp "$out/share/gnome-shell/extensions/ddterm@amezin.github.com/ddterm/app/dependencies-notification.js"
     '';
   }))
 
