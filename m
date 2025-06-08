From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpredict-unstable: 2.4.0-unstable-2024-09-17 -> 2.2.1-unstable-2024-09-17
Date: Sun, 08 Jun 2025 22:19:44 +0000
Message-ID: <415123.patch.5800effac738@nixpkgs.nixlore.dev>
In-Reply-To: <415123@nixpkgs.nixlore.dev>
References: <415123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415123/commits/5800effac7388bfd65c6c2133824d76fb55725a9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 61858bcd7d1d67b02df9e5db75057516099bd137)
---
 pkgs/by-name/gp/gpredict-unstable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gpredict-unstable/package.nix b/pkgs/by-name/gp/gpredict-unstable/package.nix
index b048563a747b..54b9fe5e824c 100644
--- a/pkgs/by-name/gp/gpredict-unstable/package.nix
+++ b/pkgs/by-name/gp/gpredict-unstable/package.nix
@@ -11,7 +11,7 @@
 }).overrideAttrs
   (finalAttrs: {
     # Next version is 2.4.0
-    version = "2.4.0-unstable-2024-09-17";
+    version = "2.2.1-unstable-2024-09-17";
 
     src = fetchFromGitHub {
       owner = "csete";
