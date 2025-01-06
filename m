From: "Korrat" <korrat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: remove old dependency on notify-osd
Date: Mon, 06 Jan 2025 14:14:09 +0000
Message-ID: <371456.patch.e61f1c0e9c38@nixpkgs.nixlore.dev>
In-Reply-To: <371456@nixpkgs.nixlore.dev>
References: <371456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371456/commits/e61f1c0e9c384ead5de27b64a53042d58b7a1c1c
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency was removed in nyxt 2.0.0 and is not mentioned as in use.
The package builds fine without.

https://github.com/atlas-engineer/nyxt/blob/2.0.0/documents/CHANGELOG.org#200
---
 pkgs/applications/networking/browsers/nyxt/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 5c1d3a610e8d..1f05ff540cee 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -10,7 +10,6 @@
   gobject-introspection,
   gsettings-desktop-schemas,
   glib-networking,
-  notify-osd,
   gtk3,
   glib,
   gdk-pixbuf,
@@ -51,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     gobject-introspection
     gsettings-desktop-schemas
     glib-networking
-    notify-osd
     gtk3
     gstreamer
     gst-libav
