From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s7: 11.2-unstable-2024-12-10 -> 11.2-unstable-2024-12-19
Date: Sat, 21 Dec 2024 07:58:34 +0000
Message-ID: <367037.patch.c6f03b62ff84@nixpkgs.nixlore.dev>
In-Reply-To: <367037@nixpkgs.nixlore.dev>
References: <367037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367037/commits/c6f03b62ff842cfdb2d04d569d8d2718654e2003
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s7/s7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/s7/s7/package.nix b/pkgs/by-name/s7/s7/package.nix
index 59823d1d2073..022c0ce15ab1 100644
--- a/pkgs/by-name/s7/s7/package.nix
+++ b/pkgs/by-name/s7/s7/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s7";
-  version = "11.2-unstable-2024-12-10";
+  version = "11.2-unstable-2024-12-19";
 
   src = fetchFromGitLab {
     domain = "cm-gitlab.stanford.edu";
     owner = "bil";
     repo = "s7";
-    rev = "9228fbb69835a8b414cba028d56ee7ddf4479e14";
-    hash = "sha256-qvkkRc3UivsAAu9b48K+6dpl91MDnTsU/zyN4hfKUCo=";
+    rev = "a5515d455f5aca49d5275a5a35ac88935f3ad401";
+    hash = "sha256-Ik3edzpO9hIhJBZHyzL/CsTVKGbDdGVfE9pNrBeSjp8=";
   };
 
   buildInputs = [
