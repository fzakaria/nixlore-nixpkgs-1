From: "Denis Falqueto" <denisfalqueto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devbox from 0.8.2 to 0.9.1
Date: Thu, 29 Feb 2024 19:09:29 +0000
Message-ID: <292392.patch.46d5309cbdb5@nixpkgs.nixlore.dev>
In-Reply-To: <292392@nixpkgs.nixlore.dev>
References: <292392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292392/commits/46d5309cbdb50977a6e70e4568f291c949c5f291
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update version of devbox from 0.8.2 to 0.9.1
---
 pkgs/development/tools/devbox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
index f6dadecaefa4..11af5223ad72 100644
--- a/pkgs/development/tools/devbox/default.nix
+++ b/pkgs/development/tools/devbox/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "devbox";
-  version = "0.8.2";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "jetpack-io";
     repo = pname;
     rev = version;
-    hash = "sha256-Hh4SfmdR7hujc6Ty+ay8uyl1vkjYuxwa5J5RacqHOAE=";
+    hash = "sha256-b86aaef26c201627d93b0b73b8f799226faa1d454b083f340c3c497785fae980";
   };
 
   ldflags = [
