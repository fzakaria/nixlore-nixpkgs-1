From: "Jerry Hou" <jerry8137@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] feat(foxglove-studio): update maintainer
Date: Thu, 20 Feb 2025 15:25:45 +0000
Message-ID: <383673.patch.6eff13e0daeb@nixpkgs.nixlore.dev>
In-Reply-To: <383673@nixpkgs.nixlore.dev>
References: <383673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383673/commits/6eff13e0daebc4f9b1119afe485f8719b77d08b3
X-GitHub-Login: jerry8137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxglove-studio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
index e9358551d3b5..ece0d1a42702 100644
--- a/pkgs/by-name/fo/foxglove-studio/package.nix
+++ b/pkgs/by-name/fo/foxglove-studio/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation {
     description = "Foxglove studio";
     homepage = "https://foxglove.dev/";
     license = licenses.mpl20;
-    maintainers = with lib.maintainers; [ "Chun-Yu Hou" ];
+    maintainers = with lib.maintainers; [ jerry8137 ];
     platforms = [ "x86_64-linux" ];
   };
 }
