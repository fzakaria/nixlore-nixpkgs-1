From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] matrix-appservice-discord: set meta.mainProgram
Date: Mon, 11 Dec 2023 20:50:18 +0000
Message-ID: <273635.patch.4b1cb3475d7d@nixpkgs.nixlore.dev>
In-Reply-To: <273635@nixpkgs.nixlore.dev>
References: <273635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273635/commits/4b1cb3475d7d03c25ed8ad5d834cfcdef1dbac16
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-appservice-discord/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
index b1d14319638d..605df82b5771 100644
--- a/pkgs/servers/matrix-appservice-discord/default.nix
+++ b/pkgs/servers/matrix-appservice-discord/default.nix
@@ -103,5 +103,6 @@ in mkYarnPackage rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pacien ];
     platforms = lib.platforms.linux;
+    mainProgram = "matrix-appservice-discord";
   };
 }
