From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] s
Date: Sat, 11 Jan 2025 17:30:33 +0000
Message-ID: <372991.patch.ca4d670934d6@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/ca4d670934d6e775f0d48896a2f5ee6f71bc8ff9
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 186dcd8ebe48..d55ecb96250c 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
 
     echo "STORE_PATH=\"$out/${pname}-${version}\"" > $out/${pname}-${version}/store_path.txt
 
-    chmod +x "$out/${pname}-${version}/acesx86_64";
+    chmod +x "$out/bin/acesx86_64";
   runHook postInstall
   '';
 
