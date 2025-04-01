From: "sehe" <sgheeren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.47.1510 -> 2.48.1517
Date: Tue, 01 Apr 2025 13:07:00 +0000
Message-ID: <395171.patch.5a3b760aa7fe@nixpkgs.nixlore.dev>
In-Reply-To: <395171@nixpkgs.nixlore.dev>
References: <395171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395171/commits/5a3b760aa7fe75753a71463895acb0d1dc0ab730
X-GitHub-Login: sehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://community.roonlabs.com/t/roon-2-48-build-1516-1517-and-arc-1-64-build-347-350-are-live/295727
---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index 4d0d447930c5..b6c3eee521c1 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.47.1510";
+  version = "2.48.1517";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-xuXQLniV2PKIeupfCH00j0e9mRxLocEraENqIUkdWNo=";
+    hash = "sha256-2H8lQykhzbHcEW/+Rj+4eQdUMUugUeXivz+/+MEAYxk=";
   };
 
   dontConfigure = true;
