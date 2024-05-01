From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyprland: add johnrtitor as maintainer
Date: Wed, 01 May 2024 19:00:43 +0000
Message-ID: <308345.patch.5d91718a90a6@nixpkgs.nixlore.dev>
In-Reply-To: <308345@nixpkgs.nixlore.dev>
References: <308345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308345/commits/5d91718a90a63b0f882e4e2187d65e99bfb366de
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprland/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pyprland/package.nix b/pkgs/by-name/py/pyprland/package.nix
index b5b719c74cbf..309f680751f7 100644
--- a/pkgs/by-name/py/pyprland/package.nix
+++ b/pkgs/by-name/py/pyprland/package.nix
@@ -58,7 +58,7 @@ python3Packages.buildPythonApplication rec {
     description = "An hyperland plugin system";
     homepage = "https://github.com/hyprland-community/pyprland";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iliayar ];
+    maintainers = with lib.maintainers; [ iliayar johnrtitor ];
     platforms = lib.platforms.linux;
   };
 }
