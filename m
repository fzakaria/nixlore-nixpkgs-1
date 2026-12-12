From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] cinnamon-settings-daemon: 6.8.2 -> 6.8.4
Date: Sat, 12 Dec 2026 15:42:00 +0000
Message-ID: <601406.patch.a5e952bc868b@nixpkgs.nixlore.dev>
In-Reply-To: <601406@nixpkgs.nixlore.dev>
References: <601406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601406/commits/a5e952bc868bfa5c1f7519ca6eb108772f984c7c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon-settings-daemon/compare/6.8.2...6.8.4
---
 pkgs/by-name/ci/cinnamon-settings-daemon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
index a6b126a4bbbd..76ab126b5bb4 100644
--- a/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
+++ b/pkgs/by-name/ci/cinnamon-settings-daemon/package.nix
@@ -32,13 +32,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cinnamon-settings-daemon";
-  version = "6.8.2";
+  version = "6.8.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "cinnamon-settings-daemon";
     tag = finalAttrs.version;
-    hash = "sha256-WQDJumJo0sVls5hmMSGNMh3og1uQSXRTAjSFa3uFbN8=";
+    hash = "sha256-u5kP5sPhLdsblc/fAwNHMHLjCBE2xxQCkCT6wNx2npA=";
   };
 
   buildInputs = [
