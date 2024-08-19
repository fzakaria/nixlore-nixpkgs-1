From: "Alexander Ben Nasrallah" <me@abn.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockroachdb-bin: remove neosimsim from meta.maintainers
Date: Mon, 19 Aug 2024 10:02:20 +0000
Message-ID: <335778.patch.85f5b4310cee@nixpkgs.nixlore.dev>
In-Reply-To: <335778@nixpkgs.nixlore.dev>
References: <335778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335778/commits/85f5b4310cee5404cd7bf86caf1454b487c223b7
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
index 594cdc1a36b2..7fbaff27d947 100644
--- a/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
+++ b/pkgs/servers/sql/cockroachdb/cockroachdb-bin.nix
@@ -41,6 +41,6 @@ buildFHSEnv {
     description = "Scalable, survivable, strongly-consistent SQL database";
     license = licenses.bsl11;
     platforms = [ "aarch64-linux" "x86_64-linux" ];
-    maintainers = with maintainers; [ rushmorem thoughtpolice neosimsim ];
+    maintainers = with maintainers; [ rushmorem thoughtpolice ];
   };
 }
