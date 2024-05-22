From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hicolor-icon-theme: adopt
Date: Wed, 22 May 2024 16:19:36 +0000
Message-ID: <313716.patch.8d37b16fb388@nixpkgs.nixlore.dev>
In-Reply-To: <313716@nixpkgs.nixlore.dev>
References: <313716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313716/commits/8d37b16fb3884f03fce05f9272a856bc2ed22d84
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/hicolor-icon-theme/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/icons/hicolor-icon-theme/default.nix b/pkgs/data/icons/hicolor-icon-theme/default.nix
index 9d2f506def5b..12275c7b1623 100644
--- a/pkgs/data/icons/hicolor-icon-theme/default.nix
+++ b/pkgs/data/icons/hicolor-icon-theme/default.nix
@@ -22,5 +22,6 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://icon-theme.freedesktop.org/releases/";
     platforms = platforms.unix;
     license = licenses.gpl2Only;
+    maintainers = with maintainers; [ jopejoe1 ];
   };
 }
