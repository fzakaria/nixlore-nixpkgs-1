From: "Lucas da Costa" <lucasdacosta@usp.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Fix license
Date: Fri, 01 Dec 2023 17:43:32 +0000
Message-ID: <271493.patch.a0937649a145@nixpkgs.nixlore.dev>
In-Reply-To: <271493@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493/commits/a0937649a145fe8fb8078e7968ba80de1c5ed4f6
X-GitHub-Login: lcscosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/en-croissant/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/en-croissant/default.nix b/pkgs/games/en-croissant/default.nix
index fcfd407d8615..5ff2c6635a95 100644
--- a/pkgs/games/en-croissant/default.nix
+++ b/pkgs/games/en-croissant/default.nix
@@ -38,9 +38,9 @@ stdenv.mkDerivation rec {
     description = "A Modern Chess Database";
     homepage = "https://github.com/franciscoBSalgueiro/en-croissant/";
     maintainers = [ maintainers.lcscosta ];
-    license = licenses.mit;
+    license = licenses.gpl3;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = platforms.linux;
     mainProgram = "en-croissant";
   };
-}
\ No newline at end of file
+}
