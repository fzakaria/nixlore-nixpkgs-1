From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.projects: 0-unstable-2025-03-02 -> 0-unstable-2025-03-03
Date: Sun, 13 Apr 2025 13:11:16 +0000
Message-ID: <398354.patch.26cd709f351f@nixpkgs.nixlore.dev>
In-Reply-To: <398354@nixpkgs.nixlore.dev>
References: <398354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398354/commits/26cd709f351ff2a7e5791cd81d0be31ea7be18d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index cf8c7d54b35a..f0a9cf929391 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,7 +5,7 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2025-03-02";
+  version = "0-unstable-2025-03-03";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
