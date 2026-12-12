From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] aws-lc: 5.15.0 -> 5.16.0
Date: Sat, 12 Dec 2026 15:19:36 +0000
Message-ID: <601400.patch.6aaa81f4d8eb@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6aaa81f4d8ebd124c74d58b091aa113fdaede218
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151936.nO02rHlyNSSizcfZniWluetnvqIP2u5XnddL-MPvI6o@z>

changelog: https://github.com/aws/aws-lc/releases/tag/v5.16.0
diff: https://github.com/aws/aws-lc/compare/v5.15.0...v5.16.0
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 68308ab2af9b..3f5e0bde1a17 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.15.0";
+  version = "5.16.0";
 
   patches = [
     ./fix-dynamic-loading-test.patch
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cniDQSJJ+koznu57kQwgOD7ATCg65umNf56T8PinZIM=";
+    hash = "sha256-RzaQpDHo4LGvOcV6DOmAJxuMZKyMA1FFHLT6QTSIHqU=";
   };
 
   outputs = [
