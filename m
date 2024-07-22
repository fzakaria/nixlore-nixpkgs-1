From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpress: 6.5.5 -> 6.6
Date: Mon, 22 Jul 2024 23:45:19 +0000
Message-ID: <329275.patch.2eac0cd70f5d@nixpkgs.nixlore.dev>
In-Reply-To: <329275@nixpkgs.nixlore.dev>
References: <329275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329275/commits/2eac0cd70f5dc8f748a03d93f007206427729874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index aab023ce4baf..2c77bf8c2fe2 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -9,7 +9,7 @@
     hash = "sha256-aLOO/XgjI3d/+1BpHDT2pGR697oceghjzOId1MjC+wQ=";
   };
   wordpress6_5 = {
-    version = "6.5.5";
-    hash = "sha256-bIRmTqmzIRo1KdhAcJa1GxhVcTEiEaLFPzlNFbzfLcQ=";
+    version = "6.6";
+    hash = "sha256-pfg4R53RRvkXOnA2NRWz3DSi51LM9txUTeoLND7yWQk=";
   };
 }
