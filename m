From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] appflowy: 0.7.9 -> 0.8.0
Date: Sat, 26 Oct 2024 19:18:49 +0000
Message-ID: <351509.patch.c7d0039a39ea@nixpkgs.nixlore.dev>
In-Reply-To: <351509@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509/commits/c7d0039a39eab9faa4a76034caebfd93a197bff9
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.8.0
---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index 7fa008305524..faba4f21e81e 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -17,11 +17,11 @@ let
     rec {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-r8M3XchvmkjPDEmUmsOSWbfZ0LoFRiOiJ5DQ5MXizXU=";
+        hash = "sha256-1Aq76+52BTwS+M/oqBcX+2LlrbRdVBUR3RY2eHt88YI=";
       };
       x86_64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-FE1JUVMw4GbPXbPaKn46iDihS5v88L+Kpm6wXv5T8A0=";
+        hash = "sha256-4lRv3OqGqJADxE6QZvPkVTd0hjx4u41YJHUynpHBhvk=";
       };
       aarch64-darwin = x86_64-darwin;
     }
@@ -30,7 +30,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.7.9";
+  version = "0.8.0";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
