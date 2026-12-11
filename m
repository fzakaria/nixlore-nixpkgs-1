From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seanime: 3.10.4 -> 3.10.5
Date: Fri, 11 Dec 2026 12:03:04 +0000
Message-ID: <600756.patch.225f3adf4215@nixpkgs.nixlore.dev>
In-Reply-To: <600756@nixpkgs.nixlore.dev>
References: <600756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600756/commits/225f3adf4215e04c514d1d53822ae57824b31497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211120304.9KZSJYlYv7Pa4dLBGHLDWxgXS5BlDkDPApxaZHZSppc@z>

---
 pkgs/by-name/se/seanime/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/se/seanime/package.nix b/pkgs/by-name/se/seanime/package.nix
index 11a8f9f1a82a..91bc14c435e2 100644
--- a/pkgs/by-name/se/seanime/package.nix
+++ b/pkgs/by-name/se/seanime/package.nix
@@ -11,13 +11,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "seanime";
-  version = "3.10.4";
+  version = "3.10.5";
 
   src = fetchFromGitHub {
     owner = "5rahim";
     repo = "seanime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3vJ3gtXa5RBpHCQikY+YEmyKRjThyzPyjTHuzOuUaS4=";
+    hash = "sha256-UBHHFP64HFrTwf3rIxj+YZltUIPj+iTGaXXHFXZPMHU=";
   };
 
   nativeBuildInputs = [
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     npmRoot = "seanime-web";
     npmDeps = fetchNpmDeps {
       src = "${finalAttrs.src}/seanime-web";
-      hash = "sha256-fVZQADT1owzzqUjjamD8lzmEjLAJqYPatLOYvuBzSQQ=";
+      hash = "sha256-ZDogHic2RFOjAKgiEWwNg3kSiaq5HVquqetQcNFyvA4=";
     };
   };
 
@@ -44,7 +44,7 @@ buildGoModule (finalAttrs: {
     rm -rf .github
   '';
 
-  vendorHash = "sha256-dCFDttoAqhXEErRtOS5Ti3CxyionxQQTglnOmsVRMto=";
+  vendorHash = "sha256-erfGc6sMJXFuF0wM803NOfqsatgc5oZWjjzAWGCttSo=";
 
   subPackages = [ "." ];
 
