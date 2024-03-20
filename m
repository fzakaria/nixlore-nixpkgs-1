From: "Sean Link" <sean.link@lightdeckdx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkbin: removed thefossguy from maintainer list
Date: Wed, 20 Mar 2024 18:28:11 +0000
Message-ID: <297511.patch.32dd56f420ad@nixpkgs.nixlore.dev>
In-Reply-To: <297511@nixpkgs.nixlore.dev>
References: <297511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297511/commits/32dd56f420ad27eae44af2e47a59898529512b29
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkbin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index f0d320dfef95..89fee2c976ae 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     description = "Rockchip proprietary bootloader blobs";
     homepage = "https://github.com/rockchip-linux/rkbin";
     license = licenses.unfree;
-    maintainers = with maintainers; [ thefossguy ];
+    maintainers = with maintainers; [ ];
     platforms = [ "aarch64-linux" ];
   };
 }
