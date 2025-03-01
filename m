From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flameshot: 12.1.0-unstable-2025-02-12 -> 12.1.0-unstable-2025-03-10
Date: Sat, 01 Mar 2025 05:43:38 +0000
Message-ID: <385988.patch.9d2ee1d6be43@nixpkgs.nixlore.dev>
In-Reply-To: <385988@nixpkgs.nixlore.dev>
References: <385988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385988/commits/9d2ee1d6be434aac1368ccb878bc63bdcaea477e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flameshot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
index 559fc3c476b4..882685e3ced5 100644
--- a/pkgs/by-name/fl/flameshot/package.nix
+++ b/pkgs/by-name/fl/flameshot/package.nix
@@ -25,13 +25,13 @@ in
 stdenv'.mkDerivation {
   pname = "flameshot";
   # wlr screenshotting is currently only available on unstable version (>12.1.0)
-  version = "12.1.0-unstable-2025-02-12";
+  version = "12.1.0-unstable-2025-03-10";
 
   src = fetchFromGitHub {
     owner = "flameshot-org";
     repo = "flameshot";
-    rev = "7aa69e4e253b0a69b67c018b701db5ee8448142c";
-    hash = "sha256-1OPZsOoe+z7xql1o44BisxF/pWqd5vx2a+Ar0gLerVA=";
+    rev = "1997aed8a332eeb3b468559bf454c5d78b4d2cbb";
+    hash = "sha256-liiL0/H70XfsG2zM7N+GuIdvd6RE29QXYQLExiYCuvc=";
   };
 
   patches = [
