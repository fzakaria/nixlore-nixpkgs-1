From: "Robert Timis" <65460527+TimisRobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flink: fix, remove extra "
Date: Fri, 20 Oct 2023 16:34:55 +0000
Message-ID: <262335.patch.0fffb95d11bd@nixpkgs.nixlore.dev>
In-Reply-To: <262335@nixpkgs.nixlore.dev>
References: <262335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262335/commits/0fffb95d11bda5ed4c7eb1be9d47675b7405d746
X-GitHub-Login: TimisRobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/flink/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/flink/default.nix b/pkgs/applications/networking/cluster/flink/default.nix
index f0547dcf5609..70c70d9ead43 100644
--- a/pkgs/applications/networking/cluster/flink/default.nix
+++ b/pkgs/applications/networking/cluster/flink/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${jre}/bin
 
     cat <<EOF >> $out/opt/flink/conf/flink-conf.yaml
-    env.java.home: ${jre}"
+    env.java.home: ${jre}
     env.log.dir: /tmp/flink-logs
     EOF
   '';
