From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xtf: 0-unstable-2024-07-25 -> 0-unstable-2024-08-30
Date: Mon, 09 Sep 2024 13:34:27 +0000
Message-ID: <340784.patch.7c4ff8df70f6@nixpkgs.nixlore.dev>
In-Reply-To: <340784@nixpkgs.nixlore.dev>
References: <340784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340784/commits/7c4ff8df70f600cdf0f1e6e84d083062dbd0bdf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xtf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xt/xtf/package.nix b/pkgs/by-name/xt/xtf/package.nix
index b30c0a973f9f..bb2916c54eb4 100644
--- a/pkgs/by-name/xt/xtf/package.nix
+++ b/pkgs/by-name/xt/xtf/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "xtf";
-  version = "0-unstable-2024-07-25";
+  version = "0-unstable-2024-08-30";
 
   outputs = [
     "out" # xtf-runner and test suite.
@@ -20,8 +20,8 @@ stdenv.mkDerivation {
 
   src = fetchgit {
     url = "https://xenbits.xenproject.org/git-http/xtf.git";
-    rev = "f37c4574dd79d058c035be989ac6648508556a1a";
-    hash = "sha256-3eOKQXdyFX0iY90UruK8lLfnXQt+cOlvyW/KMj2hczQ=";
+    rev = "f503efe8e5cf8858ec0704f1aaa82d0bf50891a5";
+    hash = "sha256-ccI9FcrK7T4Zrv3przZ7qZhJ/ZsPPi+1KOIVCdFKKdc=";
   };
 
   nativeBuildInputs =
