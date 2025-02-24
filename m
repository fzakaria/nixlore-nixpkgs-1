From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprlock: 0.6.2 -> 0.7.0
Date: Mon, 24 Feb 2025 04:10:46 +0000
Message-ID: <384675.patch.1737468528aa@nixpkgs.nixlore.dev>
In-Reply-To: <384675@nixpkgs.nixlore.dev>
References: <384675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384675/commits/1737468528aae6bc9999e4b529ed1b26297658a1
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hyprwm/hyprlock/releases/tag/v0.7.0
Diff: https://github.com/hyprwm/hyprlock/compare/v0.6.2...v0.7.0
---
 pkgs/by-name/hy/hyprlock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index 5f0c800b27a1..4159f9ab4552 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -28,13 +28,13 @@
 
 gcc14Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprlock";
-  version = "0.6.2";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprlock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PotjNmR69yAEZP/Dn4lB0p7sHBjAPclNDbc5WkBZx4s=";
+    hash = "sha256-U+8HOPgfrNkFEadoyB9GXSPPFW/Uytvb3TxyqW3JOw4=";
   };
 
   nativeBuildInputs = [
