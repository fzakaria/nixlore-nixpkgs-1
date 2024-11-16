From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrbk: add mainProgram
Date: Sat, 16 Nov 2024 04:25:42 +0000
Message-ID: <356351.patch.7a20b18b470d@nixpkgs.nixlore.dev>
In-Reply-To: <356351@nixpkgs.nixlore.dev>
References: <356351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356351/commits/7a20b18b470d67e3d5e5baa629376ce02d00a4b3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 846ac99b901913827ace726d479e21388648dda2)
---
 pkgs/tools/backup/btrbk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/btrbk/default.nix b/pkgs/tools/backup/btrbk/default.nix
index 36bd2065de7e..ed98074f2e65 100644
--- a/pkgs/tools/backup/btrbk/default.nix
+++ b/pkgs/tools/backup/btrbk/default.nix
@@ -69,5 +69,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     platforms = platforms.unix;
     maintainers = with maintainers; [ asymmetric ];
+    mainProgram = "btrbk";
   };
 }
