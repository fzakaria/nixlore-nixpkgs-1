From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] karlender: add bot-wxt1221 as maintainers
Date: Tue, 05 Nov 2024 10:48:07 +0000
Message-ID: <353793.patch.9a47d382c37a@nixpkgs.nixlore.dev>
In-Reply-To: <353793@nixpkgs.nixlore.dev>
References: <353793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353793/commits/9a47d382c37a6f942175c654bd42d22cfe484105
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlender/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/karlender/package.nix b/pkgs/by-name/ka/karlender/package.nix
index e811d86bac6c..f908979a7023 100644
--- a/pkgs/by-name/ka/karlender/package.nix
+++ b/pkgs/by-name/ka/karlender/package.nix
@@ -82,7 +82,10 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "karlender";
     homepage = "https://gitlab.com/floers/karlender";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ chuangzhu ];
+    maintainers = with lib.maintainers; [
+      chuangzhu
+      bot-wxt1221
+    ];
     platforms = lib.platforms.linux;
   };
 }
