From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] go_1_27: 1.27.4 -> 1.27.5
Date: Sat, 12 Dec 2026 15:19:15 +0000
Message-ID: <601400.patch.766577bb85de@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/766577bb85de60464be05b253181cc3758933ab2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151915.YCBPnUX-zsdmaS_I6uBA6946EUNqwo36vbVNEpq80uc@z>

changelog: https://go.dev/doc/devel/release#go1.27.minor
diff: https://github.com/golang/go/compare/go1.27.4...go1.27.5

Fixes: CVE-2026-97048, CVE-2026-97050, CVE-2026-97049, CVE-2026-97044,
CVE-2026-97047, CVE-2026-97053
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 3e398bef7a3e..bc7321a20d67 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -8,10 +8,10 @@ let
   mkGoDerivation = callPackage ./generic.nix { };
 in
 mkGoDerivation (finalAttrs: {
-  version = "1.27.4";
+  version = "1.27.5";
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-c8+4VxrsDAEXdofbhxY9Rqog6XeWcncokaoXZU2aYJk=";
+    hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
   };
   patches = [
     # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
