From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtickit: 0.4.3 -> 0.4.5
Date: Mon, 24 Mar 2025 06:22:19 +0000
Message-ID: <392638.patch.9a1d0dc15c0e@nixpkgs.nixlore.dev>
In-Reply-To: <392638@nixpkgs.nixlore.dev>
References: <392638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392638/commits/9a1d0dc15c0e7e54b71193d57cb9caed480fd47d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtickit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtickit/package.nix b/pkgs/by-name/li/libtickit/package.nix
index c67745e3e771..b0ae23194ccf 100644
--- a/pkgs/by-name/li/libtickit/package.nix
+++ b/pkgs/by-name/li/libtickit/package.nix
@@ -9,7 +9,7 @@
   unibilium,
 }:
 let
-  version = "0.4.3";
+  version = "0.4.5";
 in
 stdenv.mkDerivation {
   pname = "libtickit";
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     owner = "leonerd";
     repo = "libtickit";
     rev = "v${version}";
-    hash = "sha256-QCrym8g5J1qwsFpU/PB8zZIWdM3YzOySknISSbQE4Sc=";
+    hash = "sha256-q8JMNFxmnyOiUso4nXLZjJIBFYR/EF6g45lxVeY0f1s=";
   };
 
   patches = [
