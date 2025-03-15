From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydralauncher: 3.2.3 -> 3.3.0
Date: Sat, 15 Mar 2025 01:05:14 +0000
Message-ID: <389984.patch.633b653f35b0@nixpkgs.nixlore.dev>
In-Reply-To: <389984@nixpkgs.nixlore.dev>
References: <389984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389984/commits/633b653f35b0abe40abbafe163d980271bfcfb3a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hydralauncher/hydra/compare/v3.2.3...v3.3.0

Changelog: https://github.com/hydralauncher/hydra/releases/tag/v3.3.0
---
 pkgs/by-name/hy/hydralauncher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hy/hydralauncher/package.nix b/pkgs/by-name/hy/hydralauncher/package.nix
index a821386608bf..439512157995 100644
--- a/pkgs/by-name/hy/hydralauncher/package.nix
+++ b/pkgs/by-name/hy/hydralauncher/package.nix
@@ -6,10 +6,10 @@
 }:
 let
   pname = "hydralauncher";
-  version = "3.2.3";
+  version = "3.3.0";
   src = fetchurl {
     url = "https://github.com/hydralauncher/hydra/releases/download/v${version}/hydralauncher-${version}.AppImage";
-    hash = "sha256-iQL/xEyVgNfAeiz41sos8nbrGRxzQWR618EikPLS/Ig=";
+    hash = "sha256-5F/RcsRKMAMfXaPOmEkqTrJ4Zgp0+sQ36kPj0p5VUa0=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname src version; };
