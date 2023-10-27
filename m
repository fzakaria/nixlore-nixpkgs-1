From: "Jennifer Graul" <jennifer.graul@wobcom.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] oxidized: replace netali with wdz team as maintainer
Date: Fri, 27 Oct 2023 08:38:41 +0000
Message-ID: <263735.patch.60d2232969bc@nixpkgs.nixlore.dev>
In-Reply-To: <263735@nixpkgs.nixlore.dev>
References: <263735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263735/commits/60d2232969bcba4c7ed6e4797bd85009d5686cf8
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/oxidized/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/oxidized/default.nix b/pkgs/tools/admin/oxidized/default.nix
index 0969acab5e44..6e09092874cc 100644
--- a/pkgs/tools/admin/oxidized/default.nix
+++ b/pkgs/tools/admin/oxidized/default.nix
@@ -14,7 +14,7 @@ bundlerApp {
     description = "A network device configuration backup tool. It's a RANCID replacement!";
     homepage    = "https://github.com/ytti/oxidized";
     license     = licenses.asl20;
-    maintainers = with maintainers; [ nicknovitski netali ];
+    maintainers = with maintainers; [ nicknovitski ] ++ teams.wdz.members;
     platforms   = platforms.linux;
   };
 }
