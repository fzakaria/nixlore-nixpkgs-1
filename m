From: =?utf-8?q?Luk=C3=A1=C5=A1_Kucharczyk?= <lukas@kucharczyk.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthingtray: set mainProgram
Date: Mon, 17 Feb 2025 16:26:29 +0000
Message-ID: <382867.patch.a0d8769244ab@nixpkgs.nixlore.dev>
In-Reply-To: <382867@nixpkgs.nixlore.dev>
References: <382867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382867/commits/a0d8769244ab912cafdee16399b93bbb325ec8a6
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index 6cded45faf1c..9acd79fbf379 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -120,5 +120,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ doronbehar ];
     platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "syncthingtray";
   };
 })
