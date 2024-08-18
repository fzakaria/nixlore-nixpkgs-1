From: "rok" <acadx0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oracle-instantclient: add aca as a maintainer
Date: Sun, 18 Aug 2024 07:11:54 +0000
Message-ID: <335529.patch.7ec6cf05642e@nixpkgs.nixlore.dev>
In-Reply-To: <335529@nixpkgs.nixlore.dev>
References: <335529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335529/commits/7ec6cf05642e3dce56e08a93110922a00c82f2dc
X-GitHub-Login: aca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oracle-instantclient/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
index 1b388ca74b41..e90066966abc 100644
--- a/pkgs/development/libraries/oracle-instantclient/default.nix
+++ b/pkgs/development/libraries/oracle-instantclient/default.nix
@@ -157,7 +157,7 @@ in stdenv.mkDerivation {
     license = licenses.unfree;
     platforms =
       [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-    maintainers = with maintainers; [ dylanmtaylor ];
+    maintainers = with maintainers; [ dylanmtaylor aca ];
     hydraPlatforms = [ ];
   };
 }
