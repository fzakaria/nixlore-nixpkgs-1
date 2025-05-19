From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] logseq: 0.10.10 -> 0.10.11
Date: Mon, 19 May 2025 15:48:51 +0000
Message-ID: <408760.patch.d4d3e2473c5e@nixpkgs.nixlore.dev>
In-Reply-To: <408760@nixpkgs.nixlore.dev>
References: <408760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408760/commits/d4d3e2473c5e12751e2b9ef9b0a65362592366f5
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logseq/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
index 0a328e5b13b4..0dbb35f7fcd8 100644
--- a/pkgs/by-name/lo/logseq/package.nix
+++ b/pkgs/by-name/lo/logseq/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq";
-  version = "0.10.10";
+  version = "0.10.11";
 
   src = fetchFromGitHub {
     owner = "logseq";
     repo = "logseq";
     tag = "${finalAttrs.version}";
-    hash = "sha256-eqs6yTooN40b30jwftXMXpIt6JA9zghVb39XXXsh3Ps=";
+    hash = "sha256-FtS+G+EyQYTZMj1ZEhd51xMWl67Xi5JW5JHokPTWQxE=";
   };
 
   patches = [
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   yarnOfflineCacheRoot = fetchYarnDeps {
     name = "logseq-${finalAttrs.version}-yarn-deps-root";
     inherit (finalAttrs) src;
-    hash = "sha256-bPhBvVFN7Vii5p2v3aBOkan6lsqWeYGhs4LnBdN/ETc=";
+    hash = "sha256-Lz63rtah5DHkxJhXgSSwsLlrPVTHm1OuT5TeTuTvp+I=";
   };
 
   # ./static and ./resources are combined into ./static by the build process
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     name = "logseq-${finalAttrs.version}-yarn-deps-static-resources";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/static";
-    hash = "sha256-xuZj2EKHxvkiDPKMLh3ZSvLT54k+buHqg9lRTFv8rNI=";
+    hash = "sha256-BXQu+j6RsoMsKQt4GI0V1RO4sLGJzcG46UtNCRsjsY0=";
   };
 
   yarnOfflineCacheAmplify = fetchYarnDeps {
