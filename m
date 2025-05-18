From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catppuccin-fcitx5: 0-unstable-2025-03-22 -> 0-unstable-2025-05-16
Date: Sun, 18 May 2025 00:06:55 +0000
Message-ID: <408205.patch.b604ac857ebb@nixpkgs.nixlore.dev>
In-Reply-To: <408205@nixpkgs.nixlore.dev>
References: <408205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408205/commits/b604ac857ebb5bea254bbfc7feb7b5a709f32e29
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catppuccin-fcitx5/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
index d062438f5e48..07af8309f261 100644
--- a/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
+++ b/pkgs/by-name/ca/catppuccin-fcitx5/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "catppuccin-fcitx5";
-  version = "0-unstable-2025-03-22";
+  version = "0-unstable-2025-05-16";
 
   src = fetchFromGitHub {
     owner = "catppuccin";
     repo = "fcitx5";
-    rev = "383c27ac46cbb55aa5f58acbd32841c1ed3a78a0";
-    hash = "sha256-n83f9ge4UhBFlgCPRCXygcVJiDp7st48lAJHTm1ohR4=";
+    rev = "393845cf3ed0e0000bfe57fe1b9ad75748e2547f";
+    hash = "sha256-ss0kW+ulvMhxeZKBrjQ7E5Cya+02eJrGsE4OLEkqKks=";
   };
 
   dontConfigure = true;
