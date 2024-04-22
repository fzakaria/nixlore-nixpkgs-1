From: "Julien Goux" <julien.goux@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] infisical: fix typo in team scope
Date: Mon, 22 Apr 2024 07:05:57 +0000
Message-ID: <305931.patch.bfe5c0c4df03@nixpkgs.nixlore.dev>
In-Reply-To: <305931@nixpkgs.nixlore.dev>
References: <305931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305931/commits/bfe5c0c4df03e877a3c824dfaa4ad8f4e1aa1194
X-GitHub-Login: jgoux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ce19130170c2..61c2e321e233 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -471,7 +471,7 @@ with lib.maintainers; {
     members = [
       akhilmhdh
     ];
-    scope = "Maintain Infisical.";
+    scope = "Maintain Infisical";
     shortName = "Infisical";
   };
 
