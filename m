From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.projects: 0-unstable-2025-03-03 -> 0-unstable-2025-05-17
Date: Wed, 21 May 2025 06:08:35 +0000
Message-ID: <409295.patch.4a8807180365@nixpkgs.nixlore.dev>
In-Reply-To: <409295@nixpkgs.nixlore.dev>
References: <409295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409295/commits/4a88071803654e5b916cc49088490740a46f360b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index f0a9cf929391..0246c5cb5fc4 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2025-03-03";
+  version = "0-unstable-2025-05-17";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "4f11eccf835556600a37730b383ee12f00d4fc59";
-    hash = "sha256-XHGlQn0Nsxh/WScz4v2I+IWvzGJ9QTXbB7zgSCPQ+E0=";
+    rev = "df44165610faa66f623a3e2085e05085cba23d66";
+    hash = "sha256-XVN605TujmA4f1gCjJRnBBrCjmfoTdtNwhRBEqTBnLM=";
   };
 
   meta = {
