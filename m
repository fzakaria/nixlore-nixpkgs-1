From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btc-rpc-explorer: add cacert to inputs
Date: Sun, 12 May 2024 18:52:41 +0000
Message-ID: <311140.patch.b4ec2f910310@nixpkgs.nixlore.dev>
In-Reply-To: <311140@nixpkgs.nixlore.dev>
References: <311140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311140/commits/b4ec2f910310538166f85de4e3b08ca0aeef6f91
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/btc-rpc-explorer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/btc-rpc-explorer/default.nix b/pkgs/tools/misc/btc-rpc-explorer/default.nix
index 9e548d5f3dfd..6a44123e508e 100644
--- a/pkgs/tools/misc/btc-rpc-explorer/default.nix
+++ b/pkgs/tools/misc/btc-rpc-explorer/default.nix
@@ -4,6 +4,7 @@
 , pkg-config
 , python3
 , vips
+, cacert
 }:
 
 buildNpmPackage rec {
@@ -28,6 +29,7 @@ buildNpmPackage rec {
   nativeBuildInputs = [
     pkg-config
     python3
+    cacert
   ];
 
   buildInputs = [
