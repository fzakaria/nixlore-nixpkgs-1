From: "Marc Plano-Lesay" <kernald@enoent.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyfinder-cli: add darwin as supported platform
Date: Thu, 16 May 2024 13:24:24 +0000
Message-ID: <312203.patch.c963dd50c5d4@nixpkgs.nixlore.dev>
In-Reply-To: <312203@nixpkgs.nixlore.dev>
References: <312203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312203/commits/c963dd50c5d417d9aac6b2602487e6ecb12005e0
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/keyfinder-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/keyfinder-cli/default.nix b/pkgs/applications/audio/keyfinder-cli/default.nix
index 33adb65f5e8a..9fe910d85769 100644
--- a/pkgs/applications/audio/keyfinder-cli/default.nix
+++ b/pkgs/applications/audio/keyfinder-cli/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
       used to estimate the musical key of many different audio formats.
     '';
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "keyfinder-cli";
   };
 }
