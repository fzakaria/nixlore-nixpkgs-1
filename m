From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scc: 3.3.5 -> 3.4.0
Date: Wed, 23 Oct 2024 10:36:37 +0000
Message-ID: <350684.patch.70e3fbac841d@nixpkgs.nixlore.dev>
In-Reply-To: <350684@nixpkgs.nixlore.dev>
References: <350684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350684/commits/70e3fbac841d1b3434e572ee5ea00f96f6f475ea
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scc/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scc/package.nix b/pkgs/by-name/sc/scc/package.nix
index bdd5ab70ba3c..f3494d5bd31f 100644
--- a/pkgs/by-name/sc/scc/package.nix
+++ b/pkgs/by-name/sc/scc/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "scc";
-  version = "3.3.5";
+  version = "3.4.0";
 
   src = fetchFromGitHub {
     owner = "boyter";
     repo = "scc";
     rev = "v${version}";
-    hash = "sha256-7qenc/1FEwiyR7qz6u8L35Wb8zAUVQ5sG5bvYpZKdzs=";
+    hash = "sha256-B6QYG4ZREZEaSfOLo5nwi6yFXkFBWvSsXwnZog1uBj8=";
   };
 
   vendorHash = null;
@@ -27,8 +27,6 @@ buildGoModule rec {
       Br1ght0ne
     ];
     license = with licenses; [
-      unlicense
-      # or
       mit
     ];
   };
