From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] eintopf.frontend: 0.14.1 -> 0.14.2
Date: Tue, 03 Dec 2024 13:34:19 +0000
Message-ID: <361451.patch.0c05d5b34a8a@nixpkgs.nixlore.dev>
In-Reply-To: <361451@nixpkgs.nixlore.dev>
References: <361451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361451/commits/0c05d5b34a8aebdb7e1f35e95af3b8191ac4949b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3edb98d8c2d55901ee4c2de49b1aef54f38dbed)
---
 pkgs/by-name/ei/eintopf/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ei/eintopf/frontend.nix b/pkgs/by-name/ei/eintopf/frontend.nix
index c87c850eeb06..28e545c17798 100644
--- a/pkgs/by-name/ei/eintopf/frontend.nix
+++ b/pkgs/by-name/ei/eintopf/frontend.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/backstage/yarn.lock";
-    hash = "sha256-7Br2FBhLZf7Cuul5n55EHfqyW8GbujB+yZ/RK6f7I4M=";
+    hash = "sha256-3TPBrQxvTfmBfhAavHy8eDcZwRZMwu0dCovnE1fcuTE=";
   };
 
   nativeBuildInputs = [
