From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xdg-desktop-portal-hyprland: 1.3.2 -> 1.3.3
Date: Mon, 22 Jul 2024 14:36:29 +0000
Message-ID: <329170.patch.a6a804027fc3@nixpkgs.nixlore.dev>
In-Reply-To: <329170@nixpkgs.nixlore.dev>
References: <329170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329170/commits/a6a804027fc37d181308f4c87737f28199d39c29
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
index aae6d6d695f3..b20e9d7f9eae 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-hyprland/package.nix
@@ -27,13 +27,13 @@
 }:
 stdenv.mkDerivation (self: {
   pname = "xdg-desktop-portal-hyprland";
-  version = "1.3.2";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "xdg-desktop-portal-hyprland";
     rev = "v${self.version}";
-    hash = "sha256-KsX7sAwkEFpXiwyjt0HGTnnrUU58wW1jlzj5IA/LRz8=";
+    hash = "sha256-cyyxu/oj4QEFp3CVx2WeXa9T4OAUyynuBJHGkBZSxJI=";
   };
 
   patches = [
