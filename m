From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] ffmpeg: fix segfault using libx265
Date: Wed, 19 Feb 2025 02:04:30 +0000
Message-ID: <383233.patch.3aef3fa90197@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233/commits/3aef3fa90197054ca7b88ecc1859c65d88a5cec4
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 3905823fed6f..06fee74ea453 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -28,7 +28,7 @@ let
   };
 
   v7 = {
-    version = "7.1";# release/7.1
+    version = "7.1"; # release/7.1
     rev = "8cabfd922a726a964eeae8b5276583f470df39c3";
     hash = "sha256-qkfth1Hi97cEHmnBpVc2SJxF2Uq5tQqa6ulnT0YA5lA=";
   };
