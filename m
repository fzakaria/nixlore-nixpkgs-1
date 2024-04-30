From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redisinsight: fix license being commented out
Date: Tue, 30 Apr 2024 08:14:32 +0000
Message-ID: <307945.patch.3a91c49917af@nixpkgs.nixlore.dev>
In-Reply-To: <307945@nixpkgs.nixlore.dev>
References: <307945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307945/commits/3a91c49917af6c8180938906e264cbbddd87541e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/redisinsight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/redisinsight/default.nix b/pkgs/development/tools/redisinsight/default.nix
index ffb5d9c547fd..1131e495e86c 100644
--- a/pkgs/development/tools/redisinsight/default.nix
+++ b/pkgs/development/tools/redisinsight/default.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "RedisInsight Redis client powered by Electron";
     homepage = "https://github.com/RedisInsight/RedisInsight";
-    #license = licenses.sspl;
+    license = lib.licenses.sspl;
     maintainers = with lib.maintainers; [
       gmemstr
       tomasajt
