From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beekeeper-studio: 5.0.6 -> 5.0.9
Date: Sun, 22 Dec 2024 03:13:30 +0000
Message-ID: <367278.patch.006deac63d1d@nixpkgs.nixlore.dev>
In-Reply-To: <367278@nixpkgs.nixlore.dev>
References: <367278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367278/commits/006deac63d1d66e525693c7a58076242c8753c6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index d7bcf0e3fdff..03b439ff058e 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "beekeeper-studio";
-  version = "5.0.6";
+  version = "5.0.9";
 
   plat =
     {
@@ -19,8 +19,8 @@ let
 
   hash =
     {
-      aarch64-linux = "sha256-lZPqemD1ciJp2eFnwVkhWg0SyR4IL9dQsGMItn839bc=";
-      x86_64-linux = "sha256-5Vlin5Cz6MnOX2Hr5cUHGcStwP7YzR+mv53oL7iMMdg=";
+      aarch64-linux = "sha256-Ky7nowci7PNp9IAbmnr1W8+sN8A9f2BakBRUQHx14HY=";
+      x86_64-linux = "sha256-DAxY2b6WAl9llgDr5SNlvp8ZnwQuVKVrC4T++1FyiZE=";
     }
     .${stdenv.hostPlatform.system};
 
