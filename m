From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud29: 29.0.5 -> 29.0.6
Date: Tue, 03 Sep 2024 19:52:45 +0000
Message-ID: <339331.patch.12e141300293@nixpkgs.nixlore.dev>
In-Reply-To: <339331@nixpkgs.nixlore.dev>
References: <339331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339331/commits/12e141300293866fe487faaa4e331484fbe2d37e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v29.0.6
(cherry picked from commit cda2242214c48d1facf258f6b5ee04830b444175)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 13536e5f56c1..c8dd213ae9f3 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -56,8 +56,8 @@ in {
   };
 
   nextcloud29 = generic {
-    version = "29.0.5";
-    hash = "sha256-x/6cYeXsMKXlmejxUqGCXfaE0w6JnbDKqIaMjWe1Oiw=";
+    version = "29.0.6";
+    hash = "sha256-3GC+A/0X4wuv7ypNT+stCWqnekxrTyHJhXYOU3+EAeM=";
     packages = nextcloud29Packages;
   };
 
