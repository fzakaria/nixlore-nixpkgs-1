From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shards: 0.17.4 -> 0.19.1
Date: Thu, 28 Mar 2024 15:01:37 +0000
Message-ID: <299776.patch.7de8786e7cf4@nixpkgs.nixlore.dev>
In-Reply-To: <299776@nixpkgs.nixlore.dev>
References: <299776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299776/commits/7de8786e7cf41c4033510209d88d108482917d02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/shards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
index dd4a75202561..e30707eacff1 100644
--- a/pkgs/development/tools/build-managers/shards/default.nix
+++ b/pkgs/development/tools/build-managers/shards/default.nix
@@ -39,8 +39,8 @@ let
 in
 rec {
   shards_0_17 = generic {
-    version = "0.17.4";
-    hash = "sha256-DAFKmr57fW2CWiexbP4Mvoqfh9ALpYEZv3NFK4Z4Zo4=";
+    version = "0.19.1";
+    hash = "sha256-LOdI389nVsFXkKPKco1C+O710kBlWImzCvdBBYEsWQQ=";
   };
 
   shards = shards_0_17;
