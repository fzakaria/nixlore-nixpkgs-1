From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quadrapassel: 50.2 -> 51.1
Date: Sat, 12 Dec 2026 13:03:43 +0000
Message-ID: <601334.patch.cd89f67bc642@nixpkgs.nixlore.dev>
In-Reply-To: <601334@nixpkgs.nixlore.dev>
References: <601334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601334/commits/cd89f67bc642e789849a829048ae4876311d2f40
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/GNOME/quadrapassel/-/raw/51.1/NEWS

diff: https://gitlab.gnome.org/GNOME/quadrapassel/-/compare/50.2...51.1
---
 pkgs/by-name/qu/quadrapassel/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qu/quadrapassel/package.nix b/pkgs/by-name/qu/quadrapassel/package.nix
index d3d415d9a3ab..e1a96a4e30c5 100644
--- a/pkgs/by-name/qu/quadrapassel/package.nix
+++ b/pkgs/by-name/qu/quadrapassel/package.nix
@@ -5,10 +5,7 @@
   pkg-config,
   gtk4,
   libadwaita,
-  pango,
   gnome,
-  gdk-pixbuf,
-  librsvg,
   libmanette,
   blueprint-compiler,
   wrapGAppsHook4,
@@ -22,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "quadrapassel";
-  version = "50.2";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/quadrapassel/${lib.versions.major finalAttrs.version}/quadrapassel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-z5mB/WbOy9jsWz5i9SXRTy/OXkd7xdkTqKy+7j/6FH0=";
+    hash = "sha256-g3O0zgG6dS5xbd0pAlicSgGWV8105Pd60fSI30c12VQ=";
   };
 
   nativeBuildInputs = [
@@ -42,9 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4
     libadwaita
-    pango
-    gdk-pixbuf
-    librsvg
     libmanette
     # for libgnome-games-support + sound feature
     libsndfile
