From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stardust: add marcin-serwin as maintainer
Date: Sun, 09 Mar 2025 12:48:38 +0000
Message-ID: <388426.patch.6af50086464a@nixpkgs.nixlore.dev>
In-Reply-To: <388426@nixpkgs.nixlore.dev>
References: <388426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388426/commits/6af50086464aa079c66d6037d7afed87838e7931
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index f53096c5fc4d..530c4a93c7d8 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -58,7 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Space flight simulator";
     homepage = "http://iwar.free.fr/spip/rubrique2.html";
     mainProgram = "stardust";
-    maintainers = with lib.maintainers; [ raskin ];
+    maintainers = with lib.maintainers; [
+      raskin
+      marcin-serwin
+    ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
   };
