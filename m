From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] micro: adopted by AndersonTorres
Date: Mon, 29 Jul 2024 01:57:44 +0000
Message-ID: <330755.patch.7e84c1a28307@nixpkgs.nixlore.dev>
In-Reply-To: <330755@nixpkgs.nixlore.dev>
References: <330755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330755/commits/7e84c1a28307e877e599c1165a5928a55244a2bb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because dtzWill is inactive.
---
 pkgs/by-name/mi/micro/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index beaf6791f842..cf0fbafd684c 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -61,7 +61,7 @@ buildGoModule rec {
     homepage = "https://micro-editor.github.io";
     description = "Modern and intuitive terminal-based text editor";
     license = licenses.mit;
-    maintainers = with maintainers; [ dtzWill ];
+    maintainers = with maintainers; [ AndersonTorres ];
     mainProgram = "micro";
   };
 }
