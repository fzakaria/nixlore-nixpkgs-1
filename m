From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] google-chrome: add gtk4 to buildInputs
Date: Mon, 12 Aug 2024 20:27:26 +0000
Message-ID: <334230.patch.8de161752b9c@nixpkgs.nixlore.dev>
In-Reply-To: <334230@nixpkgs.nixlore.dev>
References: <334230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334230/commits/8de161752b9c28fec8521db0156f974f1c86ad7d
X-GitHub-Login: pspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3df37db21c9bb71cb30a16b77ac834f2c2931911)
---
 pkgs/by-name/go/google-chrome/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 10ab2b4c2181..0dbbe818f71a 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -173,11 +173,13 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     patchelf
   ];
+
   buildInputs = [
     # needed for XDG_ICON_DIRS
     adwaita-icon-theme
     glib
     gtk3
+    gtk4
     # needed for GSETTINGS_SCHEMAS_PATH
     gsettings-desktop-schemas
   ];
