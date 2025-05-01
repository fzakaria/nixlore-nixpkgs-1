From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lauti: rename from eintopf and update to 1.0.0
Date: Thu, 01 May 2025 09:49:44 +0000
Message-ID: <403263.patch.8b485892b7c6@nixpkgs.nixlore.dev>
In-Reply-To: <403263@nixpkgs.nixlore.dev>
References: <403263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403263/commits/8b485892b7c6761f9c28170eb28a1f3bb6eb60e2
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lauti/frontend.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/la/lauti/frontend.nix b/pkgs/by-name/la/lauti/frontend.nix
index 67b61121790d..1e0cf2851692 100644
--- a/pkgs/by-name/la/lauti/frontend.nix
+++ b/pkgs/by-name/la/lauti/frontend.nix
@@ -13,8 +13,6 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "lauti";
   inherit version src;
 
-  sourceRoot = "${finalAttrs.src.name}/";
-
   offlineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
     hash = "sha256-uIDBE4ewdzrtJqOjFQTAei1TpAjQMRqls7CtG1h8KnA=";
