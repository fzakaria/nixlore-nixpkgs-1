From: "ewuuwe" <oswald.xaver@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] fix missing newline at the end of default.nix
Date: Fri, 08 Dec 2023 21:34:20 +0000
Message-ID: <272993.patch.aab87b6b1f11@nixpkgs.nixlore.dev>
In-Reply-To: <272993@nixpkgs.nixlore.dev>
References: <272993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272993/commits/aab87b6b1f1192b171aa7642b42db6b854d2a521
X-GitHub-Login: EwuUwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/gnome-resources/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/gnome-resources/default.nix b/pkgs/tools/system/gnome-resources/default.nix
index 93c25e9b19d4..d84403acdf60 100644
--- a/pkgs/tools/system/gnome-resources/default.nix
+++ b/pkgs/tools/system/gnome-resources/default.nix
@@ -74,4 +74,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ ewuuwe ];
     platforms = platforms.linux;
   };
-}
\ No newline at end of file
+}
