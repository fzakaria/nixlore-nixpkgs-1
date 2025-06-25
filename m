From: "JasperSurmont" <jasper@surmont.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bolt-launcher: add jaspersurmont to maintainers
Date: Wed, 25 Jun 2025 20:02:19 +0000
Message-ID: <420019.patch.636a097b3558@nixpkgs.nixlore.dev>
In-Reply-To: <420019@nixpkgs.nixlore.dev>
References: <420019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420019/commits/636a097b35587f72ba24ae7737a4afb6c20d2f27
X-GitHub-Login: JasperSurmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 6f510e0f405c..aaa943dd779f 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -151,7 +151,10 @@ buildFHSEnv {
       Bolt Launcher supports HDOS/RuneLite by default with an optional feature flag for RS3 (enableRS3).
     '';
     license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ nezia jaspersurmont ];
+    maintainers = with lib.maintainers; [
+      nezia
+      jaspersurmont
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "${bolt.name}";
   };
