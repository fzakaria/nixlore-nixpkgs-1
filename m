From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athens: 0.19.2 -> 0.20.0
Date: Sat, 12 Dec 2026 11:06:39 +0000
Message-ID: <601250.patch.9a22d7f8cbd6@nixpkgs.nixlore.dev>
In-Reply-To: <601250@nixpkgs.nixlore.dev>
References: <601250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601250/commits/9a22d7f8cbd603ad8140e6697bb1284e4bfe22ed
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gomods/athens/releases/tag/v0.20.0
---
 pkgs/by-name/at/athens/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
index fb01fa56bb08..5d9cbcb46405 100644
--- a/pkgs/by-name/at/athens/package.nix
+++ b/pkgs/by-name/at/athens/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "athens";
-  version = "0.19.2";
+  version = "0.20.0";
 
   src = applyPatches {
     src = fetchFromGitHub {
