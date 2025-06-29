From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.gwenview: add actual phonon video backend using vlc
Date: Sun, 29 Jun 2025 12:58:06 +0000
Message-ID: <420980.patch.8af4b052d63e@nixpkgs.nixlore.dev>
In-Reply-To: <420980@nixpkgs.nixlore.dev>
References: <420980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420980/commits/8af4b052d63e00a7f67f4ceaf78d37e43c6b9bbc
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principal the package `phonon-backend-vlc` or `phonon-backend-gstreamer`
could have been used too, but this one is easily found in the same
package set and in the same `kdePackages` scope.
---
 pkgs/kde/gear/gwenview/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/gear/gwenview/default.nix b/pkgs/kde/gear/gwenview/default.nix
index 68a93a36738b..55d5a8b7d331 100644
--- a/pkgs/kde/gear/gwenview/default.nix
+++ b/pkgs/kde/gear/gwenview/default.nix
@@ -4,6 +4,7 @@
   qtwayland,
   qtimageformats,
   phonon,
+  phonon-vlc,
   pkg-config,
   cfitsio,
   exiv2,
@@ -23,6 +24,7 @@ mkKdeDerivation {
     qtimageformats
 
     phonon
+    phonon-vlc
 
     cfitsio
     exiv2
