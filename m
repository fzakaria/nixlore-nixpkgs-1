From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karp: 0-unstable-2025-02-04 -> 0-unstable-2025-02-21
Date: Fri, 21 Feb 2025 14:59:33 +0000
Message-ID: <383965.patch.760e9b9b15bb@nixpkgs.nixlore.dev>
In-Reply-To: <383965@nixpkgs.nixlore.dev>
References: <383965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383965/commits/760e9b9b15bb194a50a7deaa6e3ce122f67f2a0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
index 856be61fcf93..1732c9f35156 100644
--- a/pkgs/by-name/ka/karp/package.nix
+++ b/pkgs/by-name/ka/karp/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation {
   pname = "karp";
-  version = "0-unstable-2025-02-04";
+  version = "0-unstable-2025-02-21";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "karp";
-    rev = "2e54dbabddfd738104b597c34648b107aa6f6799";
-    hash = "sha256-N9mPB7BmyASWzCZNMgg9qakg0Jhn60bwbx+2Na9WumM=";
+    rev = "1da7f1e3f9b291c5031916a213d9c71ed6c39323";
+    hash = "sha256-PxiwJ9SCq6uG2F5CJFp6ta5zPLp8FnRe1jcHIs7Eg6w=";
   };
 
   nativeBuildInputs = [
