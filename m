From: "Makuru" <Makuru@Makuru.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tidb: add Makuru as maintainer
Date: Thu, 13 Jun 2024 10:34:51 +0000
Message-ID: <319540.patch.703c85cb9a69@nixpkgs.nixlore.dev>
In-Reply-To: <319540@nixpkgs.nixlore.dev>
References: <319540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319540/commits/703c85cb9a69b9a0f80d40fb843679114c0d664a
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tidb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/tidb/default.nix b/pkgs/servers/tidb/default.nix
index 9f1fdc548a65..c5da10baaa3c 100644
--- a/pkgs/servers/tidb/default.nix
+++ b/pkgs/servers/tidb/default.nix
@@ -24,7 +24,7 @@ buildGoModule rec {
     description = "Open-source, cloud-native, distributed, MySQL-Compatible database for elastic scale and real-time analytics";
     homepage = "https://pingcap.com";
     license = licenses.asl20;
-    maintainers = [];
+    maintainers = with maintainers; [ Makuru ];
     mainProgram = "tidb-server";
   };
 }
