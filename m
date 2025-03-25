From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zenmonitor: unstable-2024-05-21 -> unstable-2024-12-19
Date: Tue, 25 Mar 2025 20:36:12 +0000
Message-ID: <393199.patch.1e5ef0ca2820@nixpkgs.nixlore.dev>
In-Reply-To: <393199@nixpkgs.nixlore.dev>
References: <393199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393199/commits/1e5ef0ca2820ebc9fcfd6c04b907ca60658a53b5
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://copr.fedorainfracloud.org/coprs/shdwchn10/zenpower3/package/zenpower3-kmod/
https://gitlab.com/shdwchn10/copr-zenpower3
https://gitlab.com/shdwchn10/zenpower3

Old git.exozy.me is now https://git.unnamed.website/zenmonitor3/
---
 pkgs/by-name/ze/zenmonitor/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ze/zenmonitor/package.nix b/pkgs/by-name/ze/zenmonitor/package.nix
index 648e0e96d720..4d4d35dffcc1 100644
--- a/pkgs/by-name/ze/zenmonitor/package.nix
+++ b/pkgs/by-name/ze/zenmonitor/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromGitLab,
   pkg-config,
   gtk3,
   wrapGAppsHook3,
@@ -9,11 +9,10 @@
 
 stdenv.mkDerivation rec {
   pname = "zenmonitor";
-  version = "unstable-2024-05-21";
+  version = "unstable-2024-12-19";
 
-  src = fetchFromGitea {
-    domain = "git.exozy.me";
-    owner = "a";
+  src = fetchFromGitLab {
+    owner = "shdwchn10";
     repo = "zenmonitor3";
     rev = "a09f0b25d33967fd32f3831304be049b008cdabf";
     sha256 = "sha256-5N1Hhv2s0cv4Rujw4wFGHyIy7NyKAFThVvAo+xXqSyk=";
