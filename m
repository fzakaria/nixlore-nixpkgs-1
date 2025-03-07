From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatter: 0-unstable-2024-03-04 -> 0-unstable-2025-02-03
Date: Fri, 07 Mar 2025 18:49:56 +0000
Message-ID: <387985.patch.0204974b3838@nixpkgs.nixlore.dev>
In-Reply-To: <387985@nixpkgs.nixlore.dev>
References: <387985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387985/commits/0204974b3838f1f77b8725cef1fcc3da47b2f737
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatter/package.nix b/pkgs/by-name/fl/flatter/package.nix
index 6eea1b44d7a3..c88be0b205a2 100644
--- a/pkgs/by-name/fl/flatter/package.nix
+++ b/pkgs/by-name/fl/flatter/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "flatter";
-  version = "0-unstable-2024-03-04";
+  version = "0-unstable-2025-02-03";
 
   src = fetchFromGitHub {
     owner = "keeganryan";
     repo = "flatter";
-    rev = "c2ed0ee94b6d281df7bcbce31ca275197ef9a562";
-    hash = "sha256-1Pjn0lANXaMOqlwwdOx6X/7jtAvfa2ZWa0nDfS3T5XU=";
+    rev = "96993e47874c302395721d76d06f7ab4fee09839";
+    hash = "sha256-eMZZsgLeTzMAHohmvR13KQERtYQpB2nj/v5MCKtGFaI=";
   };
 
   strictDeps = true;
