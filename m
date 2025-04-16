From: "sehe" <github@sehe.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.48.1517 -> 2.49.1525
Date: Wed, 16 Apr 2025 22:32:17 +0000
Message-ID: <399327.patch.6c1cc0ead03b@nixpkgs.nixlore.dev>
In-Reply-To: <399327@nixpkgs.nixlore.dev>
References: <399327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399327/commits/6c1cc0ead03b451d379937c91a20bcc331901960
X-GitHub-Login: sehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.roonlabs.com/t/roon-2-49-build-1525-and-arc-1-65-build-354-are-live/296975
---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index b6c3eee521c1..af110e40e417 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.48.1517";
+  version = "2.49.1525";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-2H8lQykhzbHcEW/+Rj+4eQdUMUugUeXivz+/+MEAYxk=";
+    hash = "sha256-DYxybP7luRmR4HL6QYBeWU4ZWqlHEO2EgLeqxmFD87A=";
   };
 
   dontConfigure = true;
