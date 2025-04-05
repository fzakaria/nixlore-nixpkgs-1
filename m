From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos-artwork.wallpapers.nineish-catppuccin-latte-alt: init at 2025-01-27
Date: Sat, 05 Apr 2025 17:20:55 +0000
Message-ID: <396390.patch.662cd914504b@nixpkgs.nixlore.dev>
In-Reply-To: <396390@nixpkgs.nixlore.dev>
References: <396390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396390/commits/662cd914504b8a8fb613541907e4904228493417
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/nixos-artwork/wallpapers.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index 1ccd0677d1b1..3628085aebde 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -268,6 +268,16 @@ rec {
     license = lib.licenses.cc-by-sa-40;
   };
 
+  nineish-catppuccin-latte-alt = mkNixBackground {
+    name = "nineish-catppuccin-latte-alt-2025-01-27";
+    description = "Alternative Catppuccin Latte wallpaper for Nix inspired by simpler times";
+    src = fetchurl {
+      url = "https://raw.githubusercontent.com/NixOS/nixos-artwork/33856d7837cb8ba76c4fc9e26f91a659066ee31f/wallpapers/nix-wallpaper-nineish-catppuccin-latte-alt.png";
+      hash = "sha256-UyUQ4YQYlJrjoUX6qU6cGWjhA1AnIpQgniQermUtO2w=";
+    };
+    license = lib.licenses.cc-by-sa-40;
+  };
+
   recursive = mkNixBackground {
     name = "recursive-2022-04-19";
     description = "3D wallpaper for Nix";
