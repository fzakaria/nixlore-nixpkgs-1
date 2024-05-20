From: "Lukas Eschbacher" <eschbacher.lukas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: replace mesa-demos with glxinfo
Date: Mon, 20 May 2024 13:38:26 +0000
Message-ID: <313131.patch.401689964bc0@nixpkgs.nixlore.dev>
In-Reply-To: <313131@nixpkgs.nixlore.dev>
References: <313131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313131/commits/401689964bc0be322aa098746e2abfeafab08c1d
X-GitHub-Login: Luk-ESC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lukas Eschbacher <eschbacher.lukas@gmail.com>
---
 pkgs/games/prismlauncher/wrapper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
index 3393ff45efdc..f5b21d70844f 100644
--- a/pkgs/games/prismlauncher/wrapper.nix
+++ b/pkgs/games/prismlauncher/wrapper.nix
@@ -21,7 +21,7 @@
 , jdk21
 , gamemode
 , flite
-, mesa-demos
+, glxinfo
 , pciutils
 , udev
 , vulkan-loader
@@ -113,7 +113,7 @@ symlinkJoin {
 
       runtimePrograms = [
         xorg.xrandr
-        mesa-demos # need glxinfo
+        glxinfo
         pciutils # need lspci
       ]
       ++ additionalPrograms;
