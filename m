From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.rsync: 0-unstable-2025-04-12 -> 0-unstable-2025-04-24
Date: Fri, 09 May 2025 17:43:06 +0000
Message-ID: <405662.patch.c628fe163fbb@nixpkgs.nixlore.dev>
In-Reply-To: <405662@nixpkgs.nixlore.dev>
References: <405662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405662/commits/c628fe163fbb2c250ad8d7a2f10510998a49ac53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/rsync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
index 349d06f38b9a..33a824ca6f05 100644
--- a/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/rsync/default.nix
@@ -5,7 +5,7 @@
 }:
 mkYaziPlugin {
   pname = "rsync.yazi";
-  version = "0-unstable-2025-04-12";
+  version = "0-unstable-2025-04-24";
   src = fetchFromGitHub {
     owner = "GianniBYoung";
     repo = "rsync.yazi";
