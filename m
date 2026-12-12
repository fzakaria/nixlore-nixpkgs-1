From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulncheck: 1.4.0 -> 1.4.1
Date: Sat, 12 Dec 2026 18:32:55 +0000
Message-ID: <601458.patch.41055498b8e9@nixpkgs.nixlore.dev>
In-Reply-To: <601458@nixpkgs.nixlore.dev>
References: <601458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601458/commits/41055498b8e9ca6929680d78fc21ca7074e86e72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vulncheck/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vulncheck/package.nix b/pkgs/by-name/vu/vulncheck/package.nix
index 76df02fe987b..f4ed24692da2 100644
--- a/pkgs/by-name/vu/vulncheck/package.nix
+++ b/pkgs/by-name/vu/vulncheck/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "vulncheck";
-  version = "1.4.0";
+  version = "1.4.1";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildGoModule (finalAttrs: {
     owner = "vulncheck-oss";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lZj6g+RJTs1aPYCFAjFPG/pREsBe9mnzUFTuQuKfjzs=";
+    hash = "sha256-KlhwAw0FpYsmaBmfA7Y0K62INMBWCKOVMUS9S1/D254=";
   };
 
   subPackages = [ "cmd/vulncheck/" ];
