From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iotas: add gnome-circle team to maintainers
Date: Fri, 31 Jan 2025 23:09:01 +0000
Message-ID: <378367.patch.31f4103cb430@nixpkgs.nixlore.dev>
In-Reply-To: <378367@nixpkgs.nixlore.dev>
References: <378367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378367/commits/31f4103cb430fb55b3d4f853ed3f5b8059837432
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://thisweek.gnome.org/posts/2025/01/twig-185/#gnome-circle-apps-and-libraries
---
 pkgs/by-name/io/iotas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iotas/package.nix b/pkgs/by-name/io/iotas/package.nix
index 2563c175df51..c17fa9a21df1 100644
--- a/pkgs/by-name/io/iotas/package.nix
+++ b/pkgs/by-name/io/iotas/package.nix
@@ -75,6 +75,6 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     mainProgram = "iotas";
-    maintainers = with lib.maintainers; [ zendo ];
+    maintainers = with lib.maintainers; [ zendo ] ++ lib.teams.gnome-circle.members;
   };
 }
