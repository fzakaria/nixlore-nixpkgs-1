From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] gtkd: Remove libgda propagation
Date: Tue, 21 Jan 2025 00:58:00 +0000
Message-ID: <375415.patch.092385c8e536@nixpkgs.nixlore.dev>
In-Reply-To: <375415@nixpkgs.nixlore.dev>
References: <375415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375415/commits/092385c8e536ad88e818b49041041b2ca84d1f76
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only libgda 4 is supported but `libgda` package is version 5:
https://github.com/gtkd-developers/GtkD/blob/v3.10.0/src/gtkd/paths.d#L131
---
 pkgs/development/libraries/gtkd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gtkd/default.nix b/pkgs/development/libraries/gtkd/default.nix
index 8c06d3818aa1..a50e227124eb 100644
--- a/pkgs/development/libraries/gtkd/default.nix
+++ b/pkgs/development/libraries/gtkd/default.nix
@@ -11,7 +11,6 @@
   glib,
   gtk3,
   gtksourceview4,
-  libgda,
   libpeas,
   pango,
   pkg-config,
@@ -46,7 +45,6 @@ stdenv.mkDerivation rec {
     gst-plugins-base
     gtk3
     gtksourceview4
-    libgda
     libpeas
     librsvg
     pango
