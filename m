From: "huggy" <i@huggy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mp4fpsmod: update license
Date: Sat, 10 Aug 2024 08:14:20 +0000
Message-ID: <333632.patch.813fd7b213c7@nixpkgs.nixlore.dev>
In-Reply-To: <333632@nixpkgs.nixlore.dev>
References: <333632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333632/commits/813fd7b213c762a158d1662743027ecf27e46741
X-GitHub-Login: makeding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp4fpsmod/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mp4fpsmod/package.nix b/pkgs/by-name/mp/mp4fpsmod/package.nix
index 3d56afcc65dd..c130736e1ca2 100644
--- a/pkgs/by-name/mp/mp4fpsmod/package.nix
+++ b/pkgs/by-name/mp/mp4fpsmod/package.nix
@@ -26,11 +26,11 @@ stdenv.mkDerivation rec {
     longDescription =
       "Tiny mp4 time code editor. You can use this for changing fps, delaying audio tracks, executing DTS compression, extracting time codes of mp4.";
     homepage = "https://github.com/nu774/mp4fpsmod";
-    license = [
+    license = with lib.licenses; [
       # All files are distributed as Public Domain, except for the followings:
-      "MPL-1.1" # mp4v2
-      "BSL-1.0" # Boost
-      "BSD-2-Clause" # FreeBSD CVS
+      mpl11 # mp4v2
+      boost # Boost
+      bsd2 # FreeBSD CVS
     ];
     platforms = platforms.all;
     maintainers = with lib.maintainers; [ huggy ];
