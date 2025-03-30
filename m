From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatter: 0-unstable-2025-02-03 -> 0-unstable-2025-03-28
Date: Sun, 30 Mar 2025 07:20:41 +0000
Message-ID: <394545.patch.c84237c6f6f2@nixpkgs.nixlore.dev>
In-Reply-To: <394545@nixpkgs.nixlore.dev>
References: <394545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394545/commits/c84237c6f6f229517a22dbb3549363d179101565
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flatter/package.nix b/pkgs/by-name/fl/flatter/package.nix
index c88be0b205a2..8af87f3f2809 100644
--- a/pkgs/by-name/fl/flatter/package.nix
+++ b/pkgs/by-name/fl/flatter/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "flatter";
-  version = "0-unstable-2025-02-03";
+  version = "0-unstable-2025-03-28";
 
   src = fetchFromGitHub {
     owner = "keeganryan";
     repo = "flatter";
-    rev = "96993e47874c302395721d76d06f7ab4fee09839";
-    hash = "sha256-eMZZsgLeTzMAHohmvR13KQERtYQpB2nj/v5MCKtGFaI=";
+    rev = "13c4ef0f0abe7ad5db88b19a9196c00aa5cf067c";
+    hash = "sha256-k0FcIJARaXi602eqMSum+q1IaCs30Xi0hB/ZNNkXruw=";
   };
 
   strictDeps = true;
