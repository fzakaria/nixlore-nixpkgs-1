From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beekeeper-studio: 5.0.9 -> 5.1.5
Date: Fri, 28 Feb 2025 23:09:12 +0000
Message-ID: <385931.patch.431cc09cfe12@nixpkgs.nixlore.dev>
In-Reply-To: <385931@nixpkgs.nixlore.dev>
References: <385931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385931/commits/431cc09cfe12999c93cda36d83231c8a2c491e68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 03b439ff058e..d490da8c5503 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "beekeeper-studio";
-  version = "5.0.9";
+  version = "5.1.5";
 
   plat =
     {
@@ -20,7 +20,7 @@ let
   hash =
     {
       aarch64-linux = "sha256-Ky7nowci7PNp9IAbmnr1W8+sN8A9f2BakBRUQHx14HY=";
-      x86_64-linux = "sha256-DAxY2b6WAl9llgDr5SNlvp8ZnwQuVKVrC4T++1FyiZE=";
+      x86_64-linux = "sha256-7zKYObFLjdbM27DT1KWWyjtTRxlFVCRrw+oKcIWnOhs=";
     }
     .${stdenv.hostPlatform.system};
 
