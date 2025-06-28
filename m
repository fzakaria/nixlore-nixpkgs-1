From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faraday: 0.2.11-alpha -> 0.2.14-alpha
Date: Sat, 28 Jun 2025 16:31:25 +0000
Message-ID: <420792.patch.2dfae4cff77d@nixpkgs.nixlore.dev>
In-Reply-To: <420792@nixpkgs.nixlore.dev>
References: <420792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420792/commits/2dfae4cff77d0eeb90390d814aa6e68e7dd14401
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faraday/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faraday/package.nix b/pkgs/by-name/fa/faraday/package.nix
index 3aa54ddbcd2e..cf34ae4dd277 100644
--- a/pkgs/by-name/fa/faraday/package.nix
+++ b/pkgs/by-name/fa/faraday/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "faraday";
-  version = "0.2.11-alpha";
+  version = "0.2.14-alpha";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "faraday";
     rev = "v${version}";
-    hash = "sha256-KiGj24sBeClmzW60lRrvXwgXf3My7jhHTY+VhIMMp0k=";
+    hash = "sha256-7sCNHrtDDpxpcxmHTVq8reHjNMXKyxPbYM6H6Eqo+OY=";
   };
 
-  vendorHash = "sha256-ku/4VE1Gj62vuJLh9J6vKlxpyI7S0RsMDozV7U5YDe4=";
+  vendorHash = "sha256-xlyZEcFphXAV+7iHmJBZiQWKKBDm1cpE2Eax2fWYd0Y=";
 
   subPackages = [
     "cmd/frcli"
