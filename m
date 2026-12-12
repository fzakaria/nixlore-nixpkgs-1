From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grav_2: 2.2.29 -> 2.2.35
Date: Sat, 12 Dec 2026 09:03:08 +0000
Message-ID: <601203.patch.af4dcf744577@nixpkgs.nixlore.dev>
In-Reply-To: <601203@nixpkgs.nixlore.dev>
References: <601203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601203/commits/af4dcf744577ce10fc18ac168e6397351ddd0295
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e09dd43e78bced80bb9aba4d785a85416186eb8a)
---
 pkgs/by-name/gr/grav_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 7c77a76c3197..96e5dfb09008 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "grav";
-  version = "2.2.29";
+  version = "2.2.35";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     in
     fetchzip {
       url = "https://github.com/getgrav/grav/releases/download/${v}/grav-admin-v${v}.zip";
-      hash = "sha256-Q4dGfBID9wi3K6NAB/JFxQHrs4wqtPq9hBVd5zEJ07Q=";
+      hash = "sha256-3CrjIGuKv5yHIC/VN+xHTfzo3xVqmrslgefmuQWR63Y=";
     };
 
   patches = [
