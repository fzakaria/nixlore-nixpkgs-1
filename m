From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] metadata-cleaner: remove gnome circle team from maintainers
Date: Wed, 02 Apr 2025 04:55:12 +0000
Message-ID: <395376.patch.c68fe32804fc@nixpkgs.nixlore.dev>
In-Reply-To: <395376@nixpkgs.nixlore.dev>
References: <395376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395376/commits/c68fe32804fcc4f0f5ed5b2d43c19a5dcdf02289
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/Teams/Circle/-/commit/a6c5c84990a41d0ba6105a4de94381af0ac3bc72
---
 pkgs/by-name/me/metadata-cleaner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/metadata-cleaner/package.nix b/pkgs/by-name/me/metadata-cleaner/package.nix
index 720aa512b9d4..686ec13faded 100644
--- a/pkgs/by-name/me/metadata-cleaner/package.nix
+++ b/pkgs/by-name/me/metadata-cleaner/package.nix
@@ -69,6 +69,6 @@ python3.pkgs.buildPythonApplication rec {
       gpl3Plus
       cc-by-sa-40
     ];
-    maintainers = with lib.maintainers; [ dotlambda ] ++ lib.teams.gnome-circle.members;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
