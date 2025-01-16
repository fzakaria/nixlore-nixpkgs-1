From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud30: 30.0.4 -> 30.0.5
Date: Thu, 16 Jan 2025 22:32:07 +0000
Message-ID: <374393.patch.4801523404a4@nixpkgs.nixlore.dev>
In-Reply-To: <374393@nixpkgs.nixlore.dev>
References: <374393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374393/commits/4801523404a48a17f1ebb45e492354ca5a3aa77c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud/server/compare/v30.0.4...v30.0.5

Changelog: https://github.com/nextcloud/server/releases/tag/v30.0.5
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
 
