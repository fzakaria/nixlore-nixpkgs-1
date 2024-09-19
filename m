From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rime-ice: add xddxdd into maintainers
Date: Thu, 19 Sep 2024 02:46:44 +0000
Message-ID: <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
In-Reply-To: <342933@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933/commits/92caa3d1a80687310c07e3db289aa9de12dff913
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-ice/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
index e9917cea8e9c..9d310bcab26e 100644
--- a/pkgs/by-name/ri/rime-ice/package.nix
+++ b/pkgs/by-name/ri/rime-ice/package.nix
@@ -34,6 +34,9 @@ stdenvNoCC.mkDerivation {
     homepage = "https://github.com/iDvel/rime-ice";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ luochen1990 ];
+    maintainers = with lib.maintainers; [
+      xddxdd
+      luochen1990
+    ];
   };
 }
