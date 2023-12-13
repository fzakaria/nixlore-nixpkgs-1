From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptsd: build iptsd-calibrate
Date: Wed, 13 Dec 2023 16:51:03 +0000
Message-ID: <274016.patch.d0f6538ca067@nixpkgs.nixlore.dev>
In-Reply-To: <274016@nixpkgs.nixlore.dev>
References: <274016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274016/commits/d0f6538ca067d51b84dccc6d1c2c7b2ee3d6898a
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/iptsd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/iptsd/default.nix b/pkgs/applications/misc/iptsd/default.nix
index d1b873eae8cd..2ee445336e3b 100644
--- a/pkgs/applications/misc/iptsd/default.nix
+++ b/pkgs/applications/misc/iptsd/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dservice_manager=systemd"
     "-Dsample_config=false"
-    "-Ddebug_tools="
+    "-Ddebug_tools=calibrate"
     "-Db_lto=false"  # plugin needed to handle lto object -> undefined reference to ...
   ];
 
