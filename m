From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] php85Packages.phan: mark as broken
Date: Fri, 04 Jul 2025 06:18:55 +0000
Message-ID: <422308.patch.3f5230d2c47e@nixpkgs.nixlore.dev>
In-Reply-To: <422308@nixpkgs.nixlore.dev>
References: <422308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422308/commits/3f5230d2c47e108043bd55227af517141c5193ab
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phan/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/php-packages/phan/default.nix b/pkgs/development/php-packages/phan/default.nix
index f40573f3b965..f104081eab23 100644
--- a/pkgs/development/php-packages/phan/default.nix
+++ b/pkgs/development/php-packages/phan/default.nix
@@ -29,5 +29,6 @@
       mainProgram = "phan";
       maintainers = with lib.maintainers; [ apeschar ];
       teams = [ lib.teams.php ];
+      broken = lib.versionAtLeast php.version "8.5";
     };
   })
