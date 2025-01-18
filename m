From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud29: 29.0.10 -> 29.0.11
Date: Sat, 18 Jan 2025 11:01:27 +0000
Message-ID: <374775.patch.816e59cf71ce@nixpkgs.nixlore.dev>
In-Reply-To: <374775@nixpkgs.nixlore.dev>
References: <374775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374775/commits/816e59cf71ce54f1448e6a6eb6c4a34011c2ae31
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud/server/compare/v29.0.10...v29.0.11

Changelog: https://github.com/nextcloud/server/releases/tag/v29.0.11
(cherry picked from commit ff79a46e71440b58c65c9c0081c69cda03c54705)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index c82a53cf8c55..42afaec596d0 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -65,8 +65,8 @@ in
   };
 
   nextcloud29 = generic {
-    version = "29.0.10";
-    hash = "sha256-pYY9nxOvF38n2IMxf5bD0XbnscpwsN3XlYSUWCtJRXc=";
+    version = "29.0.11";
+    hash = "sha256-UGf8F91zICzC39m5ccp7uUy5UEghRgJ9rGILEjweztE=";
     packages = nextcloud29Packages;
   };
 
