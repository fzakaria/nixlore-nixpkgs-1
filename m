From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud30: 30.0.4 -> 30.0.5
Date: Sat, 18 Jan 2025 11:01:28 +0000
Message-ID: <374775.patch.0b86c9aff5be@nixpkgs.nixlore.dev>
In-Reply-To: <374775@nixpkgs.nixlore.dev>
References: <374775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374775/commits/0b86c9aff5be3fdf0947f7f2e6e7794f477b92eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud/server/compare/v30.0.4...v30.0.5

Changelog: https://github.com/nextcloud/server/releases/tag/v30.0.5
(cherry picked from commit 4801523404a48a17f1ebb45e492354ca5a3aa77c)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 42afaec596d0..d12ba27586ca 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -71,8 +71,8 @@ in
   };
 
   nextcloud30 = generic {
-    version = "30.0.4";
-    hash = "sha256-62qrqazvRC8rPkqZa37ope0kRC+bumgSN/so7ZcOH6U=";
+    version = "30.0.5";
+    hash = "sha256-JIxubmEs7usXDE0luFebCvDmYTq9+gfy/mmTQmt4G+o=";
     packages = nextcloud30Packages;
   };
 
