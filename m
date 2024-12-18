From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2024.263.131851 -> 2024.353.137611
Date: Wed, 18 Dec 2024 22:02:43 +0000
Message-ID: <366345.patch.fa2c57029e7b@nixpkgs.nixlore.dev>
In-Reply-To: <366345@nixpkgs.nixlore.dev>
References: <366345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366345/commits/fa2c57029e7bf1dacd3fd29c1cfd25354cb7902e
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/twingate.nix | 7 +------
 pkgs/by-name/tw/twingate/package.nix           | 4 ++--
 2 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 4e9edf6bb23d..94339d8c217a 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -1,9 +1,4 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
+{ config, lib, pkgs, ... }:
 
 let
   cfg = config.services.twingate;
diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 6525bdf0f0e4..f4be7dcc54fd 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "2024.263.131851";
+  version = "2024.353.137575";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-8rmTGCHROdq+g+IsuZUMbhXfQEKfiy0riSXjLZ2yDhA=";
+    hash = "sha256-0kX695BwdcixuYQFPDtfM2ZzGqbVfMw0WX7oN3+j/iU=";
   };
 
   buildInputs = [
