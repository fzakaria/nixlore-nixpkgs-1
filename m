From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wt: 4.11.3 -> 4.11.4
Date: Thu, 03 Apr 2025 12:44:59 +0000
Message-ID: <395749.patch.981347707cba@nixpkgs.nixlore.dev>
In-Reply-To: <395749@nixpkgs.nixlore.dev>
References: <395749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395749/commits/981347707cbaedaa0e31a3a87927cb728cf3e6a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/wt/default.nix b/pkgs/development/libraries/wt/default.nix
index 57e7b8fb80a4..58fa61e9dd20 100644
--- a/pkgs/development/libraries/wt/default.nix
+++ b/pkgs/development/libraries/wt/default.nix
@@ -80,7 +80,7 @@ let
 in
 {
   wt4 = generic {
-    version = "4.11.3";
-    sha256 = "sha256-YEzuif+8DACSVu2U4uaLncvE1WaVonJVnCf2rAc/sUc=";
+    version = "4.11.4";
+    sha256 = "sha256-ynmOUONHo8VTq8nmD+/SpDPR7bHILw8mArvY2DZJ5Hk=";
   };
 }
