From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nc4nix: 0-unstable-2024-08-01 -> 0-unstable-2024-09-07
Date: Fri, 02 Aug 2024 12:49:31 +0000
Message-ID: <331766.patch.6e24b86def4c@nixpkgs.nixlore.dev>
In-Reply-To: <331766@nixpkgs.nixlore.dev>
References: <331766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331766/commits/6e24b86def4c2ebf5a7f88ae0d639a530d0bb792
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/nc4nix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nc/nc4nix/package.nix b/pkgs/by-name/nc/nc4nix/package.nix
index cba2af827d1d..95c31ecc14c0 100644
--- a/pkgs/by-name/nc/nc4nix/package.nix
+++ b/pkgs/by-name/nc/nc4nix/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule {
   pname = "nc4nix";
-  version = "0-unstable-2024-08-01";
+  version = "0-unstable-2024-09-07";
 
   src = fetchFromGitHub {
     owner = "helsinki-systems";
     repo = "nc4nix";
-    rev = "827bb7244a3529e71c9474fe1f74aed51a4b08d5";
-    hash = "sha256-ToT+VvdXiUMmy0dNJAeyMlzMx87QhZPIwzxPXm2fR7s=";
+    rev = "6be14e56aabc0c0a686037a7d1fa6fff8ea97045";
+    hash = "sha256-RVimsyyErf9eaHLIRp5U8zHJSNC2vBlk/ga4VRitJM8=";
   };
 
   vendorHash = "sha256-qntRsv3KvAbV3lENjAHKkQOqh3uTo3gacfwase489tQ=";
