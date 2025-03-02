From: "Jameel Al-Aziz" <jameel@bastion.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-mockery: 2.52.1 -> 2.52.4
Date: Sun, 02 Mar 2025 00:27:05 +0000
Message-ID: <386264.patch.a6bf99b99009@nixpkgs.nixlore.dev>
In-Reply-To: <386264@nixpkgs.nixlore.dev>
References: <386264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386264/commits/a6bf99b99009eabee7053a479a5d0ffaf700a9c6
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-mockery/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-mockery/package.nix b/pkgs/by-name/go/go-mockery/package.nix
index c5bd0378d456..e866ccdd7725 100644
--- a/pkgs/by-name/go/go-mockery/package.nix
+++ b/pkgs/by-name/go/go-mockery/package.nix
@@ -1,14 +1,14 @@
-{ lib, buildGoModule, fetchFromGitHub, go-mockery, runCommand, go }:
+{ lib, buildGo124Module, fetchFromGitHub, go-mockery, runCommand, go }:
 
-buildGoModule rec {
+buildGo124Module rec {
   pname = "go-mockery";
-  version = "2.52.1";
+  version = "2.52.4";
 
   src = fetchFromGitHub {
     owner = "vektra";
     repo = "mockery";
     rev = "v${version}";
-    sha256 = "sha256-algCErKmB43r/t7wo8BJSM0MHRxvxVWZ2u0n1xuLLdw=";
+    sha256 = "sha256-5LGwBnUWO9iB8NVm0qxOChLri7lIQM9TYhIUTZeA1UI=";
   };
 
   preCheck = ''
@@ -24,7 +24,7 @@ buildGoModule rec {
   env.CGO_ENABLED = false;
 
   proxyVendor = true;
-  vendorHash = "sha256-nL6dDGifhtmDHfz1ae+wnmVPPQDLrRgI7v8c5cQzo8Q=";
+  vendorHash = "sha256-oNecP9ruwv/tD5Xf9zOhK6x8O2U4zHrgQJk29Ro1QGU=";
 
   subPackages = [ "." ];
 
