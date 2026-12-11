From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: 1.31.3 -> 1.32.0
Date: Fri, 11 Dec 2026 17:31:38 +0000
Message-ID: <600922.patch.ac1d60231637@nixpkgs.nixlore.dev>
In-Reply-To: <600922@nixpkgs.nixlore.dev>
References: <600922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600922/commits/ac1d60231637884bc7ed65409c56efb2011ca051
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f08550e199fc735717bd4732d1c175447570d0f2)
---
 pkgs/by-name/li/libinput/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index 4df4df9a261d..ebfcd092c0a5 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -53,7 +53,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinput";
-  version = "1.31.3";
+  version = "1.32.0";
 
   outputs = [
     "bin"
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libinput";
     repo = "libinput";
     tag = finalAttrs.version;
-    hash = "sha256-2l+YGD1AFTwJRouMg0d3nQX+2me6A4yOB4g2WE2H//g=";
+    hash = "sha256-nPvnFqb/t+1IKbdDzmr5ht/BG2OAl1AJm1c24lBULoM=";
   };
 
   nativeBuildInputs = [
