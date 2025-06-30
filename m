From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/30] enh(inputs): Use top-level X-libs ...
Date: Mon, 30 Jun 2025 15:14:24 +0000
Message-ID: <421273.patch.8cbfccc92f23@nixpkgs.nixlore.dev>
In-Reply-To: <421273@nixpkgs.nixlore.dev>
References: <421273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421273/commits/8cbfccc92f230fc19ecac08cc3c22310fb71e91e
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* This is partial (incomplete) commit.

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/th/theia/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index a3f1bb5cb6ea..3fdf14130a47 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -115,15 +115,15 @@ stdenv.mkDerivation rec {
     gtk3  # libgtk-3
     pango
     cairo
-    xorg.libX11  # DONE ABOVE
-    xorg.libXcomposite
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXrandr
+    libX11  # DONE ABOVE
+    libXcomposite
+    libXdamage
+    libXext
+    libXfixes
+    libXrandr
     libgbm
     expat
-    xorg.libxcb  # DONE ABOVE
+    libxcb  # DONE ABOVE
     libxkbcommon
 
     alsa-lib  # libasound
