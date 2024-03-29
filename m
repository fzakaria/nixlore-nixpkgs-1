From: "Iggy Ziggy" <iggy.ziggy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] bump to version 10.2.1
Date: Fri, 29 Mar 2024 10:10:43 +0000
Message-ID: <299955.patch.53f7c1d7b989@nixpkgs.nixlore.dev>
In-Reply-To: <299955@nixpkgs.nixlore.dev>
References: <299955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299955/commits/53f7c1d7b9899baa79da8bd017f401f2ba935474
X-GitHub-Login: iggyZiggy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed-vr/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/im/immersed-vr/package.nix b/pkgs/by-name/im/immersed-vr/package.nix
index 45e1a2b19525..1c2656120d22 100644
--- a/pkgs/by-name/im/immersed-vr/package.nix
+++ b/pkgs/by-name/im/immersed-vr/package.nix
@@ -6,15 +6,15 @@
 }:
 let
   pname = "immersed-vr";
-  version = "10.2.0";
+  version = "10.2.1";
 
   sources = rec {
     x86_64-linux = {
-      url = "https://web.archive.org/web/20240411143649/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
-      hash = "sha256-ZY9pwOryADkpbMLx1w5Lymx6iQ0BhIrFAAvy47wLnQ8=";
+      url = "http://web.archive.org/web/20240415082836/https://static.immersed.com/dl/Immersed-x86_64.AppImage";
+      hash = "sha256-hKaF1XzZa0qAh7r1CtK0j2JFqE16hGNBGph7aOnYJCQ=";
     };
     x86_64-darwin = {
-      url = "https://web.archive.org/web/20240411144415/https://static.immersed.com/dl/Immersed.dmg";
+      url = "http://web.archive.org/web/20240415083533/https://static.immersed.com/dl/Immersed.dmg";
       hash = "sha256-MdRJAo85xAB8OEgdQf0BjfORwSLIwtpOVwJ5qWfpXJY=";
     };
     aarch64-darwin = x86_64-darwin;
