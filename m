From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloud28: 28.0.8 -> 28.0.9
Date: Fri, 23 Aug 2024 09:05:00 +0000
Message-ID: <336732.patch.9465c61bb2eb@nixpkgs.nixlore.dev>
In-Reply-To: <336732@nixpkgs.nixlore.dev>
References: <336732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336732/commits/9465c61bb2ebc53841389cb5f413968773ab1c63
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/nextcloud/server/releases/tag/v28.0.9
(cherry picked from commit 2d60d8c861fa3c5cbc527a5bee6a44536995dbcf)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 0ac16c4678b7..ba11d32d4bc8 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -50,8 +50,8 @@ in {
   };
 
   nextcloud28 = generic {
-    version = "28.0.8";
-    hash = "sha256-VaL3RfzI8BtYFrIzM/HjAU0gQKZnlOEy3dDSGaN75To=";
+    version = "28.0.9";
+    hash = "sha256-DZd3NkDn+A6gqTP7+L0pe/JB2ghy+hzFQ1D/F5Nmmxs=";
     packages = nextcloud28Packages;
   };
 
