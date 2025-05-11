From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fioctl: 0.43 -> 0.47
Date: Sun, 11 May 2025 13:06:40 +0000
Message-ID: <406164.patch.fbea6d40846d@nixpkgs.nixlore.dev>
In-Reply-To: <406164@nixpkgs.nixlore.dev>
References: <406164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406164/commits/fbea6d40846d8ae23ce2c9629f3c3a66e2eadd87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fioctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fi/fioctl/package.nix b/pkgs/by-name/fi/fioctl/package.nix
index abccce66a7c4..201c3c79e280 100644
--- a/pkgs/by-name/fi/fioctl/package.nix
+++ b/pkgs/by-name/fi/fioctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "fioctl";
-  version = "0.43";
+  version = "0.47";
 
   src = fetchFromGitHub {
     owner = "foundriesio";
     repo = "fioctl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-hZ8jkIbNY2z4M7sHCYq6vVacetThcoYPJjkr8PFQmQA=";
+    sha256 = "sha256-H449wAeJkInc0J/1DwvdCO/38hpZIgMex0tfcO1004E=";
   };
 
-  vendorHash = "sha256-SUjHHsZGi5C5juYdJJ0Z7i6P6gySQOdn1VaReCIwfzU=";
+  vendorHash = "sha256-Q0hQg8n1CS+Q6fOmwiSzT48+8irjCexNT441k//VSVE=";
 
   ldflags = [
     "-s"
