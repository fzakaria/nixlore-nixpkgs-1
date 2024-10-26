From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] appflowy: 0.8.0 -> 0.8.1
Date: Sat, 26 Oct 2024 19:18:50 +0000
Message-ID: <351509.patch.c495b7b5eb6a@nixpkgs.nixlore.dev>
In-Reply-To: <351509@nixpkgs.nixlore.dev>
References: <351509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351509/commits/c495b7b5eb6ae61171b38e66b6054c9416b30877
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AppFlowy-IO/AppFlowy/releases/tag/0.8.1
---
 pkgs/by-name/ap/appflowy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/appflowy/package.nix b/pkgs/by-name/ap/appflowy/package.nix
index faba4f21e81e..1c671c5e6aea 100644
--- a/pkgs/by-name/ap/appflowy/package.nix
+++ b/pkgs/by-name/ap/appflowy/package.nix
@@ -17,11 +17,11 @@ let
     rec {
       x86_64-linux = {
         urlSuffix = "linux-x86_64.tar.gz";
-        hash = "sha256-1Aq76+52BTwS+M/oqBcX+2LlrbRdVBUR3RY2eHt88YI=";
+        hash = "sha256-dUBG07bEW1SFyYMJX1tcoED4u41msGOsHnXCI81fywg=";
       };
       x86_64-darwin = {
         urlSuffix = "macos-universal.zip";
-        hash = "sha256-4lRv3OqGqJADxE6QZvPkVTd0hjx4u41YJHUynpHBhvk=";
+        hash = "sha256-kb43n0m6rT7kTPCk90N9AT7Jj9+UF2gHPecr3bp0Ylc=";
       };
       aarch64-darwin = x86_64-darwin;
     }
@@ -30,7 +30,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appflowy";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchzip {
     url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${finalAttrs.version}/AppFlowy-${finalAttrs.version}-${dist.urlSuffix}";
