From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abuild: 3.14.1 -> 3.15.0
Date: Thu, 29 May 2025 14:28:50 +0000
Message-ID: <412094.patch.7ac7a7e68a9b@nixpkgs.nixlore.dev>
In-Reply-To: <412094@nixpkgs.nixlore.dev>
References: <412094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412094/commits/7ac7a7e68a9b52f2c236712f4120efdd4c75c4b3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.alpinelinux.org/alpine/abuild/-/compare/3.14.1...3.15.0

abuild: rev -> tag
---
 pkgs/by-name/ab/abuild/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ab/abuild/package.nix b/pkgs/by-name/ab/abuild/package.nix
index 33d2495bbcab..08a377463477 100644
--- a/pkgs/by-name/ab/abuild/package.nix
+++ b/pkgs/by-name/ab/abuild/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abuild";
-  version = "3.14.1";
+  version = "3.15.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.alpinelinux.org";
     owner = "alpine";
     repo = "abuild";
-    rev = finalAttrs.version;
-    hash = "sha256-gNmje4USaklwmsVGs4NMFoharEk2syCmDdQ/SCSMKsI=";
+    tag = finalAttrs.version;
+    hash = "sha256-vHRh36igfb6WZ8JdtxW8OOqgiVBAXreTy+QOOKaWEwA=";
   };
 
   buildInputs = [
