From: "Jaiden Douglas" <contact@ja1den.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rtl88xxau-aircrack: add ja1den as maintainer
Date: Mon, 15 Apr 2024 01:08:51 +0000
Message-ID: <304140.patch.0fe855112c83@nixpkgs.nixlore.dev>
In-Reply-To: <304140@nixpkgs.nixlore.dev>
References: <304140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304140/commits/0fe855112c83c2b047f33c04cf694ed21a735ec0
X-GitHub-Login: ja1den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix b/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
index 1cf5ee241d8d..44b299efdcaa 100644
--- a/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
+++ b/pkgs/os-specific/linux/rtl88xxau-aircrack/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
       (8811au, 8812au, 8814au and 8821au chipsets) with monitor mode and injection support.'';
     homepage = "https://github.com/aircrack-ng/rtl8812au";
     license = licenses.gpl2Only;
-    maintainers = [ maintainers.jethro ];
+    maintainers = [ maintainers.ja1den maintainers.jethro ];
     platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
   };
 }
