From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eduke32: 0-unstable-2025-04-11 -> 0-unstable-2025-07-04
Date: Sat, 05 Jul 2025 17:17:29 +0000
Message-ID: <422743.patch.96c8f59c8099@nixpkgs.nixlore.dev>
In-Reply-To: <422743@nixpkgs.nixlore.dev>
References: <422743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422743/commits/96c8f59c8099de4702b63ac21649187cd2ce9614
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 3033001f6545..561eafad8a9f 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -27,14 +27,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
-  version = "0-unstable-2025-04-11";
+  version = "0-unstable-2025-07-04";
 
   src = fetchFromGitLab {
     domain = "voidpoint.io";
     owner = "terminx";
     repo = "eduke32";
-    rev = "b8759847124c2c53a165a02efef4a0c778674baf";
-    hash = "sha256-+XaIoCP6TA5QMzs/VxXIv1NP8X4i9rIm6iw+pFH8Q6Q=";
+    rev = "388752735c68456b89d8acffcb836e6802308007";
+    hash = "sha256-QQ0qKY/ZK0SwxMkZ76792w7iCO+ZpGWGJutHJW1e5+Q=";
     deepClone = true;
     leaveDotGit = true;
     postFetch = ''
