From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] google-chrome: use `gnome.adwaita-icon-theme` rather than `adwaita-icon-theme`
Date: Mon, 12 Aug 2024 20:27:28 +0000
Message-ID: <334230.patch.f09849bbd305@nixpkgs.nixlore.dev>
In-Reply-To: <334230@nixpkgs.nixlore.dev>
References: <334230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334230/commits/f09849bbd3052c5b7ced220b1761ef7b8d4bd248
X-GitHub-Login: pspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 28dfa75febdd..fd1a510cd5b2 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -82,7 +82,7 @@
   libpulseaudio,
   pulseSupport ? true,
 
-  adwaita-icon-theme,
+  gnome,
   gsettings-desktop-schemas,
 
   # For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
@@ -176,7 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     # needed for XDG_ICON_DIRS
-    adwaita-icon-theme
+    gnome.adwaita-icon-theme
     glib
     gtk3
     gtk4
