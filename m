From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dediprog-sf100: 1.14.20.x -> 1.14.21,x
Date: Thu, 14 Nov 2024 13:46:55 +0000
Message-ID: <355913.patch.794fb6028ea2@nixpkgs.nixlore.dev>
In-Reply-To: <355913@nixpkgs.nixlore.dev>
References: <355913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355913/commits/794fb6028ea279eba8cbc14f660f181f6e6af8d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dediprog-sf100/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
index 8de2013b66aa..48b6e67e0143 100644
--- a/pkgs/by-name/de/dediprog-sf100/package.nix
+++ b/pkgs/by-name/de/dediprog-sf100/package.nix
@@ -8,8 +8,8 @@
 }:
 
 let
-  dediprogVersion = "1.14.20.x";
-  dediprogHash = "sha256-hQvBZIwaWEC41vj2flaekIUP9Fwtj/JPi3XwRxfUbD0=";
+  dediprogVersion = "1.14.21,x";
+  dediprogHash = "sha256-tz5qLN74IbUcvj2nXzR6Q7Nh9l/LAUy/6h43J+o8dvc=";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dediprog-sf100-linux";
