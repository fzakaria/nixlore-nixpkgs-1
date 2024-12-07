From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] chaos: format with nixfmt
Date: Sat, 07 Dec 2024 08:44:53 +0000
Message-ID: <362731.patch.2dc8bb0a824b@nixpkgs.nixlore.dev>
In-Reply-To: <362731@nixpkgs.nixlore.dev>
References: <362731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362731/commits/2dc8bb0a824bf99ef4a042955150eaf12f221743
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chaos/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ch/chaos/package.nix b/pkgs/by-name/ch/chaos/package.nix
index f77f2114d493..7d4e897c351d 100644
--- a/pkgs/by-name/ch/chaos/package.nix
+++ b/pkgs/by-name/ch/chaos/package.nix
@@ -1,6 +1,7 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
 }:
 
 buildGoModule rec {
@@ -16,9 +17,7 @@ buildGoModule rec {
 
   vendorHash = "sha256-c5J2cTzyb7CiBlS4vS3PdRhr6DhIvXE2lt40u0s6G0k=";
 
-  subPackages = [
-    "cmd/chaos/"
-  ];
+  subPackages = [ "cmd/chaos/" ];
 
   meta = with lib; {
     description = "Tool to communicate with Chaos DNS API";
