From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endgame-singularity: 1.1 -> 1.1-unstable-2025-06-04
Date: Fri, 20 Jun 2025 09:45:45 +0000
Message-ID: <418384.patch.c5e39b94ef77@nixpkgs.nixlore.dev>
In-Reply-To: <418384@nixpkgs.nixlore.dev>
References: <418384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418384/commits/c5e39b94ef77fd857aa726b0c67e76f0f90a061c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/endgame-singularity/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index 6bc2829622be..4c331b21718b 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -10,13 +10,13 @@
 
 let
   pname = "endgame-singularity";
-  version = "1.1";
+  version = "1.1-unstable-2025-06-04";
 
   main_src = fetchFromGitHub {
     owner = "singularity";
     repo = "singularity";
-    rev = "8bbc2322ad1a0e83f78f5af731dfa97b6bd63f9c";
-    hash = "sha256-HiFE746JtGjZJbiKhB3ubfb376tJmz78jUfdu3/RQic=";
+    rev = "0562c14119b4c88cb8bf81e636624abf5c7c4f83";
+    hash = "sha256-wYXuhlGp7gisgN2iRXKTpe0Om2AA8u0eBwKHHIYuqbk=";
   };
 
   music_src = fetchurl {
