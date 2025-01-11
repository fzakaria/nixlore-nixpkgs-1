From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] s
Date: Sat, 11 Jan 2025 17:31:02 +0000
Message-ID: <372991.patch.6f89f5a20ac1@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/6f89f5a20ac1af0e89f8d5dffd35e07e00d4384e
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 42fcec8c825a..6b42ba786e62 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -134,8 +134,8 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     touch store_path.sh
 
     chmod +x store_path.sh
-    cp -f store_path.sh $out/${pname}-${version}/store_path
-    ln -sf $out/${pname}-${version}/store_path.sh $out/bin/store_path.sh
+    ln -sf store_path.sh $out/${pname}-${version}/store_path
+    cp -f $out/${pname}-${version}/store_path.sh $out/bin/store_path.sh
 
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
