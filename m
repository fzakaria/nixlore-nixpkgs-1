From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atproto-goat: 0-unstable-2024-10-29 -> 0-unstable-2025-02-01
Date: Tue, 04 Feb 2025 16:25:14 +0000
Message-ID: <379372.patch.7cad2aa70b73@nixpkgs.nixlore.dev>
In-Reply-To: <379372@nixpkgs.nixlore.dev>
References: <379372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379372/commits/7cad2aa70b73f67dc71b50d52b8dc977f391f8c8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atproto-goat/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atproto-goat/package.nix b/pkgs/by-name/at/atproto-goat/package.nix
index b2ba3474d212..daf579357988 100644
--- a/pkgs/by-name/at/atproto-goat/package.nix
+++ b/pkgs/by-name/at/atproto-goat/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule rec {
   pname = "atproto-goat";
-  version = "0-unstable-2024-10-29";
+  version = "0-unstable-2025-02-01";
 
   src = fetchFromGitHub {
     owner = "bluesky-social";
     repo = "indigo";
-    rev = "983ce4a481a32a3eb2944c4c76e885d0f6006f83";
-    hash = "sha256-Jo3pI4uRyKh3yV03ijOcg+Uyu75Spmy/VS116MVgleU=";
+    rev = "fd270fbccf0ca858ed2eccdeff246a303c0be045";
+    hash = "sha256-1WK3tMz8WbuIGTHYwD0or+9D0KVezhnv3EDdK11KKp8=";
   };
 
   postPatch = ''
@@ -22,7 +22,7 @@ buildGoModule rec {
       --replace-fail '"github.com/carlmjohnson/versioninfo"' ""
   '';
 
-  vendorHash = "sha256-T+jtxubVKskrLGTUa4RI24o/WTSFCBk60HhyCFujPOI=";
+  vendorHash = "sha256-pGc29fgJFq8LP7n/pY1cv6ExZl88PAeFqIbFEhB3xXs=";
 
   subPackages = [ "cmd/goat" ];
 
