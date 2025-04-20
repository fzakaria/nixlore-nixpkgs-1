From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edl: 3.52.1-unstable-2025-03-23 -> 3.52.1-unstable-2025-04-16
Date: Sun, 20 Apr 2025 04:03:49 +0000
Message-ID: <400249.patch.c2b0adbf306a@nixpkgs.nixlore.dev>
In-Reply-To: <400249@nixpkgs.nixlore.dev>
References: <400249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400249/commits/c2b0adbf306acac52d895cccf4b98d4386290761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/edl/package.nix b/pkgs/by-name/ed/edl/package.nix
index d160d76cdbba..b516f8b19f31 100644
--- a/pkgs/by-name/ed/edl/package.nix
+++ b/pkgs/by-name/ed/edl/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonPackage {
   pname = "edl";
-  version = "3.52.1-unstable-2025-03-23";
+  version = "3.52.1-unstable-2025-04-16";
 
   src = fetchFromGitHub {
     owner = "bkerler";
     repo = "edl";
-    rev = "9acf74d0ccca4aff85c8698cdd49ad964128e7d1";
+    rev = "3adab1652cdac05cb567646dda94ea06a14f8961";
     fetchSubmodules = true;
-    hash = "sha256-mdA3a3VS0oDt1Y4n/KPzXUVq/ldyvpJjMtkv9i5w1Jg=";
+    hash = "sha256-fhbZ0KZLE4jdTjvlZNKlXgE0kta7YXWsG7xkIznchGU=";
   };
 
   propagatedBuildInputs = with python3Packages; [
