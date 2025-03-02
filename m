From: "Andriy Mykhaylyk" <erp.lsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update vendor hash
Date: Sun, 02 Mar 2025 17:45:29 +0000
Message-ID: <386436.patch.bdcffdb29a74@nixpkgs.nixlore.dev>
In-Reply-To: <386436@nixpkgs.nixlore.dev>
References: <386436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386436/commits/bdcffdb29a74159bf1559e680e4494169d5cff2c
X-GitHub-Login: erplsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grocy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index 4976249fa375..a1b62e792432 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -19,7 +19,7 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-jIlFQFXtxZ/rrPs9iSCn32scXPgi1ed4o8qXKm/WrrQ=";
   };
 
-  vendorHash = "sha256-DxxFL0eRI3dyanVDF1ULCP01qWXOBIBGZd1gPO8Gvak=";
+  vendorHash = "sha256-cKKJFsDoQqiW7qicZi2sZ6Fmymg/4oU45PWJ0NsjjtY=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
