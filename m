From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-protocols: 0-unstable-2025-04-14 -> 0-unstable-2025-04-22
Date: Fri, 25 Apr 2025 08:03:58 +0000
Message-ID: <401667.patch.e183e1c12bf8@nixpkgs.nixlore.dev>
In-Reply-To: <401667@nixpkgs.nixlore.dev>
References: <401667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401667/commits/e183e1c12bf875fca334767227a3153d8b4bbcd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-protocols/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-protocols/package.nix b/pkgs/by-name/co/cosmic-protocols/package.nix
index 7a01b5746413..e43792ba97aa 100644
--- a/pkgs/by-name/co/cosmic-protocols/package.nix
+++ b/pkgs/by-name/co/cosmic-protocols/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cosmic-protocols";
-  version = "0-unstable-2025-04-14";
+  version = "0-unstable-2025-04-22";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-protocols";
-    rev = "67df697105486fa4c9dd6ce00889c8b0526c9bb4";
-    hash = "sha256-rogV5BTloAatfinrgl7I6hakybLkPRKhnwlILBGKkQU=";
+    rev = "bc4af9183e0967802d7fbe91ba811a29ca6a3b67";
+    hash = "sha256-zWLzlZZRXqIMZf05172MR0LBj6hHxhPhDz1/92GHrAY=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
