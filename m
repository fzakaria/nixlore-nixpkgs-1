From: "Ameya Shenoy" <shenoy.ameya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chore: update fabric ai
Date: Thu, 27 Mar 2025 10:48:02 +0000
Message-ID: <393682.patch.887206e941ef@nixpkgs.nixlore.dev>
In-Reply-To: <393682@nixpkgs.nixlore.dev>
References: <393682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393682/commits/887206e941ef8f2423980235e4d7a34e9d6f67e3
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ameya Shenoy <shenoy.ameya@gmail.com>
---
 pkgs/by-name/fa/fabric-ai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
index 02a3c2b0b8b9..278f09dde5de 100644
--- a/pkgs/by-name/fa/fabric-ai/package.nix
+++ b/pkgs/by-name/fa/fabric-ai/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "fabric-ai";
-  version = "1.4.122";
+  version = "1.4.165";
 
   src = fetchFromGitHub {
     owner = "danielmiessler";
     repo = "fabric";
     rev = "v${version}";
-    hash = "sha256-wFVb2IdYB1T7wozQcjxLE7uVRsIFkPL5rS/8V0LnRcg=";
+    hash = "sha256-up+Azh99nGBsRssF7ODDrwRClCqxM4U35xgMB5NP77s=";
   };
 
   vendorHash = "sha256-eV+Wb3IL8veO7NF5Y5zLgTW9eHJF6ke/0SrDojHF3X8=";
