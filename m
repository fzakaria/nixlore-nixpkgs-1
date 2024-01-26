From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud-notify_push: set platforms to linux, add
Date: Fri, 26 Jan 2024 10:50:10 +0000
Message-ID: <283970.patch.0ae5f8f348ed@nixpkgs.nixlore.dev>
In-Reply-To: <283970@nixpkgs.nixlore.dev>
References: <283970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283970/commits/0ae5f8f348ed7fb00c8cc4135760b6babf787ba9
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog
---
 pkgs/servers/nextcloud/notify_push.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
index 9dee1ebe9565..c72cca0f4c23 100644
--- a/pkgs/servers/nextcloud/notify_push.nix
+++ b/pkgs/servers/nextcloud/notify_push.nix
@@ -36,9 +36,11 @@ rustPlatform.buildRustPackage rec {
   };
 
   meta = with lib; {
+    changelog = "https://github.com/nextcloud/notify_push/releases/tag/v${version}";
     description = "Update notifications for nextcloud clients";
     homepage = "https://github.com/nextcloud/notify_push";
     license = licenses.agpl3Plus;
+    platforms = platforms.linux;
     maintainers = teams.helsinki-systems.members;
   };
 }
