From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] s
Date: Sat, 11 Jan 2025 17:30:56 +0000
Message-ID: <372991.patch.b0085e19423e@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/b0085e19423eadf963cbb0f0eec6f5fcc09e3fd0
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 3bb19b0108a7..b9b782a58672 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -135,7 +135,7 @@ libPath = lib.makeLibraryPath [ autoPatchelfHook stdenv.cc.cc stdenv.cc.cc.lib r
     cp store_path.sh $out/bin/store_path.sh
     cp store_path.sh $out/${pname}-${version}/store_path
     ln -sf $out/bin/store_path.sh $out/${pname}-${version}/store_path.sh
-    install -m755 -D launcher "$out/bin/launcher"
+    ln -sf launcher "$out/bin/launcher"
     install -m755 -D gaijin_selfupdater "$out/bin"
     install -m755 -D bpreport "$out/bin"
 
