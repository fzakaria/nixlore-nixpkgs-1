From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocron: 0.14.3 -> 0.15.1
Date: Sat, 12 Dec 2026 09:34:38 +0000
Message-ID: <601215.patch.5cdb032e0a17@nixpkgs.nixlore.dev>
In-Reply-To: <601215@nixpkgs.nixlore.dev>
References: <601215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601215/commits/5cdb032e0a17b30d4e4278ddfa18415771b36b7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocron/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gocron/package.nix b/pkgs/by-name/go/gocron/package.nix
index 0e27b43a5c88..14007e1e2334 100644
--- a/pkgs/by-name/go/gocron/package.nix
+++ b/pkgs/by-name/go/gocron/package.nix
@@ -14,14 +14,14 @@
 buildGo127Module (finalAttrs: {
 
   pname = "gocron";
-  version = "0.14.3";
+  version = "0.15.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flohoss";
     repo = "gocron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UV30DSjMRNXWacJ1Vcj4Nb2yhZ0Wn9xjWtQ5w8gIRzc=";
+    hash = "sha256-z1iIzbaCx8rcAYIzytRecPOa2DEXIVEksiVSDa7yzy0=";
   };
 
   gocron-web = buildNpmPackage (finalAttrsWebassets: {
@@ -43,7 +43,7 @@ buildGo127Module (finalAttrs: {
 
   });
 
-  vendorHash = "sha256-1aLtT5/YDCbCqbyVHHcKxQyJvN6U1OnV4gx4xH9Aq3U=";
+  vendorHash = "sha256-dk2PT9dfJ0UFpauN67ByePhUnqL8H7FSyf1r68g8X/o=";
 
   postPatch = ''
     substituteInPlace handlers/web.go \
