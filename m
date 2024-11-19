From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] waveterm: 0.9.2 -> 0.9.3
Date: Tue, 19 Nov 2024 05:39:09 +0000
Message-ID: <357157.patch.63f748d12ab5@nixpkgs.nixlore.dev>
In-Reply-To: <357157@nixpkgs.nixlore.dev>
References: <357157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357157/commits/63f748d12ab50fd8fcef5e06e18450ef72ff64ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index b5be2b35e6bc..98844812d916 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -36,7 +36,7 @@ let
   inherit (stdenv.hostPlatform) system;
   selectSystem = attrs: attrs.${system};
   pname = "waveterm";
-  version = "0.9.2";
+  version = "0.9.3";
   passthru.updateScript = ./update.sh;
 
   desktopItems = [
@@ -95,8 +95,8 @@ let
           aarch64-linux = "waveterm-linux-arm64";
         };
         hash = selectSystem {
-          x86_64-linux = "sha256-s6s/SfLNVwRN50OgqWTohHT8/rFuu4P3hpxfhA7kPOU=";
-          aarch64-linux = "sha256-dxQbTPvge3QY40rWKAOV/uuTPzHsfNk9USxICoF1CQM=";
+          x86_64-linux = "sha256-zmmWQnZklnmhVrZp0F0dkVHVMW+K/VynSvbF9Zer/RE=";
+          aarch64-linux = "sha256-HRZRRUV6CVqUQYuvXBmnNcAsbZwgNDZiEf+gjdLDaPQ=";
         };
       in
       fetchzip {
@@ -172,8 +172,8 @@ let
           aarch64-darwin = "Wave-darwin-arm64";
         };
         hash = selectSystem {
-          x86_64-darwin = "sha256-5SJMLeAYk/m65hehsgDnlwS0JBLSgUP2Yx4iDtvtLS0=";
-          aarch64-darwin = "sha256-epadZvQKZtqBVUgkD76Aen752GSexYV2LQJOZ8+bcXk=";
+          x86_64-darwin = "sha256-NSpNWUWdRkB2H5l/WnI/Xyv68h0OXX7SIKyDAq0LIJM=";
+          aarch64-darwin = "sha256-QkJMrmqrveFc2StL5gVpE78DlC1OBcEV+tY7p2nJ/6I=";
         };
       in
       fetchurl {
