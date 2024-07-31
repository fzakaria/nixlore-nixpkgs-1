From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] google-chrome: add gtk4 to buildInputs
Date: Wed, 31 Jul 2024 19:03:42 +0000
Message-ID: <331348.patch.3df37db21c9b@nixpkgs.nixlore.dev>
In-Reply-To: <331348@nixpkgs.nixlore.dev>
References: <331348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331348/commits/3df37db21c9bb71cb30a16b77ac834f2c2931911
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 9d642eaf5008..b8c660a90b78 100644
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
