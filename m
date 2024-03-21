From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rkbin: re-add thefossguy as the package maintainer
Date: Thu, 21 Mar 2024 07:50:28 +0000
Message-ID: <297643.patch.911c1a8ecaa2@nixpkgs.nixlore.dev>
In-Reply-To: <297643@nixpkgs.nixlore.dev>
References: <297643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297643/commits/911c1a8ecaa26705717ccfa7863961be4f49855d
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rk/rkbin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index 89fee2c976ae..f0d320dfef95 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     description = "Rockchip proprietary bootloader blobs";
     homepage = "https://github.com/rockchip-linux/rkbin";
     license = licenses.unfree;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ thefossguy ];
     platforms = [ "aarch64-linux" ];
   };
 }
