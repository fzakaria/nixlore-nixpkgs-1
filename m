From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud-notify_push: set platforms to linux, add
Date: Sat, 27 Jan 2024 09:59:55 +0000
Message-ID: <284207.patch.adcb068d2a30@nixpkgs.nixlore.dev>
In-Reply-To: <284207@nixpkgs.nixlore.dev>
References: <284207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284207/commits/adcb068d2a304eda7b7362062d347a4f8e312c34
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog

(cherry picked from commit 0ae5f8f348ed7fb00c8cc4135760b6babf787ba9)
---
 pkgs/servers/nextcloud/notify_push.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
index a7e5ec1cde47..baf730dcb706 100644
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
     maintainers = with maintainers; [ ajs124 ];
   };
 }
