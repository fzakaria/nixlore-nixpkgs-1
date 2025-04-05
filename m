From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos-artwork.wallpapers.nineish-catppuccin-macchiato-alt: init at 2025-01-27
Date: Sat, 05 Apr 2025 17:20:57 +0000
Message-ID: <396390.patch.c186d18ec0a5@nixpkgs.nixlore.dev>
In-Reply-To: <396390@nixpkgs.nixlore.dev>
References: <396390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396390/commits/c186d18ec0a5932c3a207727288d7c57db7d29c0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/nixos-artwork/wallpapers.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index f6f4176c135b..0cfeb20557aa 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -288,6 +288,16 @@ rec {
     license = lib.licenses.cc-by-sa-40;
   };
 
+  nineish-catppuccin-macchiato-alt = mkNixBackground {
+    name = "nineish-catppuccin-macchiato-alt-2025-01-27";
+    description = "Alternative Catppuccin Macchiato wallpaper for Nix inspired by simpler times";
+    src = fetchurl {
+      url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/33856d7837cb8ba76c4fc9e26f91a659066ee31f/wallpapers/nix-wallpaper-nineish-catppuccin-macchiato-alt.png";
+      hash = "sha256-OUT0SsToRH5Zdd+jOwhr9iVBoVNUKhUkJNBYFDKZGOU=";
+    };
+    license = lib.licenses.cc-by-sa-40;
+  };
+
   recursive = mkNixBackground {
     name = "recursive-2022-04-19";
     description = "3D wallpaper for Nix";
