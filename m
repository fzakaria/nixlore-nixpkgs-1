From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] google-chrome: add gtk4 to buildInputs
Date: Thu, 01 Aug 2024 09:08:49 +0000
Message-ID: <331485.patch.8de161752b9c@nixpkgs.nixlore.dev>
In-Reply-To: <331485@nixpkgs.nixlore.dev>
References: <331485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331485/commits/8de161752b9c28fec8521db0156f974f1c86ad7d
X-GitHub-Login: jnsgruk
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
