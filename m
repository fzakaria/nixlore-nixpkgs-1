From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chawan: 0-unstable-2024-08-03 -> 0-unstable-2024-08-13
Date: Wed, 14 Aug 2024 13:45:50 +0000
Message-ID: <334624.patch.4e4fb54f7460@nixpkgs.nixlore.dev>
In-Reply-To: <334624@nixpkgs.nixlore.dev>
References: <334624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334624/commits/4e4fb54f7460db20fd63d6083b63d17a81e47434
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chawan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chawan/package.nix b/pkgs/by-name/ch/chawan/package.nix
index d4eb26d58750..b28ff232979c 100644
--- a/pkgs/by-name/ch/chawan/package.nix
+++ b/pkgs/by-name/ch/chawan/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "chawan";
-  version = "0-unstable-2024-08-03";
+  version = "0-unstable-2024-08-13";
 
   src = fetchFromSourcehut {
     owner = "~bptato";
     repo = "chawan";
-    rev = "4c64687290c908cd791a058dede9bd4f2a1c7757";
-    hash = "sha256-o0GMRNl5GiW0cJdaQYsL2JVp0CPs5VxQF8s0XEh/f7o=";
+    rev = "885a3493b6cad4b4247a200928fe61e41883aaba";
+    hash = "sha256-1HiyBQlWznOiJuxuQ8UkQaoe0fU1pkD6JQ7g+NO5pQQ=";
     fetchSubmodules = true;
   };
 
