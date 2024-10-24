From: "Jappie3" <jasper22034@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wayfreeze: add jappie3 as maintainer
Date: Thu, 24 Oct 2024 11:13:57 +0000
Message-ID: <350921.patch.6b270f042cd4@nixpkgs.nixlore.dev>
In-Reply-To: <350921@nixpkgs.nixlore.dev>
References: <350921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350921/commits/6b270f042cd4ca23f55e5079e24d6c917c19a6bc
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayfreeze/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayfreeze/package.nix b/pkgs/by-name/wa/wayfreeze/package.nix
index b679bc6f1fde..bd497113d838 100644
--- a/pkgs/by-name/wa/wayfreeze/package.nix
+++ b/pkgs/by-name/wa/wayfreeze/package.nix
@@ -26,7 +26,10 @@ rustPlatform.buildRustPackage {
     description = "Tool to freeze the screen of a Wayland compositor";
     homepage = "https://github.com/Jappie3/wayfreeze";
     license = licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ purrpurrn ];
+    maintainers = with lib.maintainers; [
+      purrpurrn
+      jappie3 /* upstream dev */
+    ];
     mainProgram = "wayfreeze";
     platforms = platforms.linux;
   };
