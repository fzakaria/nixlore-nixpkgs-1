From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.modernz: fix pname
Date: Sat, 01 Feb 2025 02:13:19 +0000
Message-ID: <378415.patch.705d7c32d0fd@nixpkgs.nixlore.dev>
In-Reply-To: <378415@nixpkgs.nixlore.dev>
References: <378415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378415/commits/705d7c32d0fdc1e198fed84b6fc559f8e6e511fa
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/modernz.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/scripts/modernz.nix b/pkgs/applications/video/mpv/scripts/modernz.nix
index 704848b263bd..0e9adbc51ca1 100644
--- a/pkgs/applications/video/mpv/scripts/modernz.nix
+++ b/pkgs/applications/video/mpv/scripts/modernz.nix
@@ -6,7 +6,7 @@
   nix-update-script,
 }:
 buildLua (finalAttrs: {
-  pname = "modernx";
+  pname = "modernz";
   version = "0.2.5";
 
   scriptPath = "modernz.lua";
