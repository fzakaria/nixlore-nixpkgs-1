From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mame: add DimitarNestorov to maintainers
Date: Mon, 06 Jan 2025 12:33:25 +0000
Message-ID: <371422.patch.c72d6a4cca01@nixpkgs.nixlore.dev>
In-Reply-To: <371422@nixpkgs.nixlore.dev>
References: <371422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371422/commits/c72d6a4cca017a90c74dbb79a07727e3546fe362
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/mame/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index dab6f657f4e2..f66e9144de38 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -223,7 +223,10 @@ stdenv.mkDerivation rec {
       bsd3
       gpl2Plus
     ];
-    maintainers = with lib.maintainers; [ thiagokokada ];
+    maintainers = with lib.maintainers; [
+      thiagokokada
+      DimitarNestorov
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "mame";
   };
