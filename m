From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! dmodman: init at 0.2.3
Date: Sat, 11 Nov 2023 17:57:26 +0000
Message-ID: <266887.patch.e0443180a81a@nixpkgs.nixlore.dev>
In-Reply-To: <266887@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887/commits/e0443180a81a5b3f9029033474929557a20ffa38
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmodman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dm/dmodman/package.nix b/pkgs/by-name/dm/dmodman/package.nix
index 6d969695ea23..85942cbefde7 100644
--- a/pkgs/by-name/dm/dmodman/package.nix
+++ b/pkgs/by-name/dm/dmodman/package.nix
@@ -43,11 +43,11 @@ rustPlatform.buildRustPackage rec {
       --replace 'Exec=dmodman' "Exec=$out/bin/dmodman"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "TUI downloader and update checker for Nexusmods.com";
     homepage = "https://github.com/dandels/dmodman";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "dmodman";
-    maintainers = [ maintainers.schnusch ];
+    maintainers = [ lib.maintainers.schnusch ];
   };
 }
