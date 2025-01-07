From: "fridtjof" <fridtjof@das-labor.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tt-rss: remove unused TTRSS_ICONS_URL
Date: Tue, 07 Jan 2025 11:37:03 +0000
Message-ID: <371761.patch.cad98697d146@nixpkgs.nixlore.dev>
In-Reply-To: <371761@nixpkgs.nixlore.dev>
References: <371761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371761/commits/cad98697d146582d4808e3394599a465ab9d0a4d
X-GitHub-Login: fridtjof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not exist anymore as of at least 0-unstable-2025-04-17
---
 nixos/modules/services/web-apps/tt-rss.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/tt-rss.nix b/nixos/modules/services/web-apps/tt-rss.nix
index e8fa85e99caf..f18ce78128c8 100644
--- a/nixos/modules/services/web-apps/tt-rss.nix
+++ b/nixos/modules/services/web-apps/tt-rss.nix
@@ -41,7 +41,6 @@ let
         putenv('TTRSS_LOCK_DIRECTORY=${cfg.root}/lock');
         putenv('TTRSS_CACHE_DIR=${cfg.root}/cache');
         putenv('TTRSS_ICONS_DIR=${cfg.root}/feed-icons');
-        putenv('TTRSS_ICONS_URL=feed-icons');
         putenv('TTRSS_SELF_URL_PATH=${cfg.selfUrlPath}');
 
         putenv('TTRSS_MYSQL_CHARSET=UTF8');
