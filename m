From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distribution: 3.1.2 -> 3.1.4
Date: Sat, 12 Dec 2026 13:05:48 +0000
Message-ID: <601336.patch.c7e4ed78ac74@nixpkgs.nixlore.dev>
In-Reply-To: <601336@nixpkgs.nixlore.dev>
References: <601336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601336/commits/c7e4ed78ac743c04b87971f4803982af74ee2fe8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distribution/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index 3d91c8a4255a..7f737891ad73 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "distribution";
-  version = "3.1.2";
+  version = "3.1.4";
 
   src = fetchFromGitHub {
     owner = "distribution";
     repo = "distribution";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mTyg/+tYSm00XGj1DttAHPKzAfEM13D8PXe1C9N9OB4=";
+    hash = "sha256-Dkr8Oh0j0smR+eldNLmRv3uBIWIIYike+cEjEYyURRI=";
   };
 
   vendorHash = null;
