From: "Alister Hood" <alister.hood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupdf: rename icon so it shows in menu
Date: Mon, 16 Jun 2025 13:27:56 +0000
Message-ID: <417246.patch.92ad4152e5f0@nixpkgs.nixlore.dev>
In-Reply-To: <417246@nixpkgs.nixlore.dev>
References: <417246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417246/commits/92ad4152e5f0312b823a0eea6976466cdc195286
X-GitHub-Login: AlisterH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 3edd5e8d23e9..0d6aacc9bd4e 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -228,7 +228,7 @@ stdenv.mkDerivation rec {
     '')
     + (lib.optionalString (enableX11 || enableGL) ''
       mkdir -p $bin/share/icons/hicolor/48x48/apps
-      cp docs/logo/mupdf-icon-48.png $bin/share/icons/hicolor/48x48/apps
+      cp docs/logo/mupdf-icon-48.png $bin/share/icons/hicolor/48x48/apps/mupdf.png
     '')
     + (
       if enableGL then
