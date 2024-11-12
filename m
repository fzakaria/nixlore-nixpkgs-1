From: "wattmto" <dev@wattmto.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fcitx5-skk: rename maintainer
Date: Tue, 12 Nov 2024 11:09:48 +0000
Message-ID: <355397.patch.ebde1b5ffa1d@nixpkgs.nixlore.dev>
In-Reply-To: <355397@nixpkgs.nixlore.dev>
References: <355397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355397/commits/ebde1b5ffa1de7fb5181009f94fcf080946caaa0
X-GitHub-Login: wattmto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
index c2679dbcd71d..7f5759705255 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-skk.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     description = "Input method engine for Fcitx5, which uses libskk as its backend";
     homepage = "https://github.com/fcitx/fcitx5-skk";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ milran ];
+    maintainers = with maintainers; [ wattmto ];
     platforms = platforms.linux;
   };
 }
