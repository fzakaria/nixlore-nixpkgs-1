From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karp: 0-unstable-2025-01-24 -> 0-unstable-2025-02-04
Date: Fri, 07 Feb 2025 00:30:12 +0000
Message-ID: <379961.patch.52a0d51c3aaf@nixpkgs.nixlore.dev>
In-Reply-To: <379961@nixpkgs.nixlore.dev>
References: <379961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379961/commits/52a0d51c3aaf9ed80a0a664e4dc73aa59ef01d86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
index b8db0482e50c..856be61fcf93 100644
--- a/pkgs/by-name/ka/karp/package.nix
+++ b/pkgs/by-name/ka/karp/package.nix
@@ -13,14 +13,14 @@
 
 stdenv.mkDerivation {
   pname = "karp";
-  version = "0-unstable-2025-01-24";
+  version = "0-unstable-2025-02-04";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "graphics";
     repo = "karp";
-    rev = "44b2e88b3c1ac5f1b37ec4080d068bf83c8328ca";
-    hash = "sha256-w9Mtw7T4LOYML0A64ctE4g6m9IaNRHidt23ZsqwUwac=";
+    rev = "2e54dbabddfd738104b597c34648b107aa6f6799";
+    hash = "sha256-N9mPB7BmyASWzCZNMgg9qakg0Jhn60bwbx+2Na9WumM=";
   };
 
   nativeBuildInputs = [
