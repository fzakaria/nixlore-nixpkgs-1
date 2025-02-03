From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] code-cursor: add aspauldingcode as maintainer
Date: Mon, 03 Feb 2025 04:56:55 +0000
Message-ID: <379019.patch.4f8d4d4cd7c9@nixpkgs.nixlore.dev>
In-Reply-To: <379019@nixpkgs.nixlore.dev>
References: <379019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379019/commits/4f8d4d4cd7c92380e1e7f43347c6d3f5512718d1
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index 47b94611e90b..99c55ac802b4 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -102,7 +102,10 @@ stdenvNoCC.mkDerivation {
     changelog = "https://cursor.com/changelog";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ sarahec ];
+    maintainers = with lib.maintainers; [
+      sarahec
+      aspauldingcode
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "cursor";
   };
