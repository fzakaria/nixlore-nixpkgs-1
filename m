From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/50] tailscale: unpin go
Date: Wed, 19 Feb 2025 09:48:27 +0000
Message-ID: <383299.patch.355f02f8610c@nixpkgs.nixlore.dev>
In-Reply-To: <383299@nixpkgs.nixlore.dev>
References: <383299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383299/commits/355f02f8610c1d718e1326313385c3a9d099b87f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 1a07ba95d71e..4f6d403b32ed 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
   fetchpatch,
   makeWrapper,
@@ -19,7 +19,7 @@
 let
   version = "1.80.2";
 in
-buildGo123Module {
+buildGoModule {
   pname = "tailscale";
   inherit version;
 
