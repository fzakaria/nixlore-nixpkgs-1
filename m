From: "fullmetalsheep" <23723926+fullmetalsheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] posting: add fullmetalsheep to maintainers
Date: Thu, 15 May 2025 19:59:53 +0000
Message-ID: <407449.patch.962998a86bc0@nixpkgs.nixlore.dev>
In-Reply-To: <407449@nixpkgs.nixlore.dev>
References: <407449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407449/commits/962998a86bc073295ec83c959d8882d5cf226c43
X-GitHub-Login: fullmetalsheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/posting/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
index 283a39d8c33f..6ad57cc142a7 100644
--- a/pkgs/by-name/po/posting/package.nix
+++ b/pkgs/by-name/po/posting/package.nix
@@ -55,7 +55,10 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://posting.sh/";
     changelog = "https://github.com/darrenburns/posting/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ jorikvanveen ];
+    maintainers = with lib.maintainers; [
+      jorikvanveen
+      fullmetalsheep
+    ];
     platforms = lib.platforms.unix;
   };
 }
