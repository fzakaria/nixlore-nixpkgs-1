From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud29: 29.0.6 -> 29.0.7
Date: Fri, 13 Sep 2024 04:32:09 +0000
Message-ID: <341480.patch.9ebd63ff032b@nixpkgs.nixlore.dev>
In-Reply-To: <341480@nixpkgs.nixlore.dev>
References: <341480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341480/commits/9ebd63ff032b6b2ec06ea65f37b56e2a35f43173
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v29.0.7
(cherry picked from commit 09fe7f8690ef16c5f4cd6a2849a161d7d00e40bc)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 0e1ef80b18aa..6b0f32253ab5 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -56,8 +56,8 @@ in {
   };
 
   nextcloud29 = generic {
-    version = "29.0.6";
-    hash = "sha256-3GC+A/0X4wuv7ypNT+stCWqnekxrTyHJhXYOU3+EAeM=";
+    version = "29.0.7";
+    hash = "sha256-9TL/wxvlqDdLXgcrhv/4dl7Bn9oMhQnO45hzCB2yxUQ=";
     packages = nextcloud29Packages;
   };
 
