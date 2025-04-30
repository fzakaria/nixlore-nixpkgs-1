From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinymembench: 0.4 -> 0.4.9-unstable-2017-02-15
Date: Wed, 30 Apr 2025 02:01:31 +0000
Message-ID: <402955.patch.3ad29bcee6c2@nixpkgs.nixlore.dev>
In-Reply-To: <402955@nixpkgs.nixlore.dev>
References: <402955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402955/commits/3ad29bcee6c26a29eccf70ffe617a4430acabf3e
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v0.4 was the last tagged version. Commits have been added to master
branch that fix building in recent compiler upgrades.  Move from tagged
release to current HEAD.
---
 pkgs/by-name/ti/tinymembench/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tinymembench/package.nix b/pkgs/by-name/ti/tinymembench/package.nix
index 0dc6f5a7fd10..2273809280d0 100644
--- a/pkgs/by-name/ti/tinymembench/package.nix
+++ b/pkgs/by-name/ti/tinymembench/package.nix
@@ -4,15 +4,15 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "tinymembench";
-  version = "0.4";
+  version = "0.4.9-unstable-2017-02-15";
 
   src = fetchFromGitHub {
     owner = "ssvb";
     repo = "tinymembench";
-    rev = "v${version}";
-    hash = "sha256-N6jHRLqVSNe+Mk3WNfIEBGtVC7Y6/sERVaeAD68LQJc=";
+    rev = "a2cf6d7e382e3aea1eb39173174d9fa28cad15f3";
+    hash = "sha256-INgvyu7jAA+07vkO9DsIDMcEy713jcnaEx3CI6GTMDA=";
   };
 
   installPhase = ''
