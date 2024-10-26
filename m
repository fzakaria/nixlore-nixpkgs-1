From: "Alexo" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] appflowy: 0.8.3 -> 0.8.4
Date: Sat, 26 Oct 2024 19:18:53 +0000
Message-ID: <351509.patch.a33f04ddae9b@nixpkgs.nixlore.dev>
In-Reply-To: <351509@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509/commits/a33f04ddae9b2e6478b1ce3a7a82d02c861bc425
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.8.4
---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index 40e884f7e92e..bcfccbd2d2b9 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -17,11 +17,11 @@ let
     rec {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-zIxNk7uwVeJlMzxi7Gxbp1TkHt5PBKnDOw7Qq5ReyFI=";
+        hash = "sha256-JzIyyCj7jhLZBXbTHYJMbxQl+C9Ju7RNyqKzowloriQ=";
       };
       x86_64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-LOQOa1qpCf3w/6kYAM8NTez/2ZkdUJGfV2kEzjQBAGA=";
+        hash = "sha256-eJ6LfSTzhwN6Am1RpITZKygRbeeCelDmmVDIDLwqdls=";
       };
       aarch64-darwin = x86_64-darwin;
     }
@@ -30,7 +30,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.8.3";
+  version = "0.8.4";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
